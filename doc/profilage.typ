
== Profilage avec dtime()
Temps moyen couche 1 : 0.000000649 s
Temps moyen couche 2 : 0.000020912 s
Temps moyen couche 3 : 0.000124601 s
Temps moyen couche 4 : 0.000083241 s
Temps moyen couche 5 : 0.000001281 s

== Profilage avec gprof
```
index % time    self  children    called     name
                                                 <spontaneous>
[1]    100.0    0.00    0.16                 main [1]
                0.11    0.00    1000/1000        calculateLayer3 [2]
                0.05    0.00    1000/1000        calculateLayer4 [3]
                0.00    0.00    1000/1000        calculateLayer2 [4]
                0.00    0.00    1000/1000        calculateLayer5 [5]
                0.00    0.00       1/1           InitHostMem [6]
-----------------------------------------------
                0.11    0.00    1000/1000        main [1]
[2]     68.8    0.11    0.00    1000         calculateLayer3 [2]
-----------------------------------------------
                0.05    0.00    1000/1000        main [1]
[3]     31.2    0.05    0.00    1000         calculateLayer4 [3]
-----------------------------------------------
                0.00    0.00    1000/1000        main [1]
[4]      0.0    0.00    0.00    1000         calculateLayer2 [4]
-----------------------------------------------
                0.00    0.00    1000/1000        main [1]
[5]      0.0    0.00    0.00    1000         calculateLayer5 [5]
-----------------------------------------------
                0.00    0.00       1/1           main [1]
[6]      0.0    0.00    0.00       1         InitHostMem [6]
-----------------------------------------------
```

== Analyse et conclusion
La couche 3 est plus longue à s'exécuter que les autres, suivis de la couche 4.

Porter la couche 3 sur le matériel est donc une piste à explorer, à voir pour la couche 4.
