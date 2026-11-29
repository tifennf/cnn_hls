CC = gcc
CFLAGS = -O2 -g
PROFIL = -pg
LDLIBS = -lm
TARGET = build/cnn
PROFIL_TARGET = build/cnn_profil
PROFIL_REPORT = reports/gprof.txt
SOURCES = src/main.c src/fonctions_ES.c src/timers_b.c

$(TARGET): $(SOURCES)
	$(CC) $(CFLAGS) $(SOURCES) -o $(TARGET) $(LDLIBS)

$(PROFIL_TARGET): $(SOURCES)
	$(CC) $(CFLAGS) $(PROFIL) $(SOURCES) -o $(PROFIL_TARGET) $(LDLIBS)

run: $(TARGET)
	./$(TARGET)

profil: $(PROFIL_TARGET)
	./$(PROFIL_TARGET)
	gprof $(PROFIL_TARGET) gmon.out > $(PROFIL_REPORT)
	rm -f gmon.out

clean:
	rm -f $(TARGET) $(PROFIL_TARGET) $(PROFIL_REPORT) gmon.out

.PHONY: run clean
