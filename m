From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [WIP/Pretty big rebuild] openjdk: 8u76 -> 8u92
Date: Tue, 03 May 2016 00:55:02 +0000
Message-ID: <15178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15178
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**WIP**: The nox review is running right now, will report back when I have the result :)

Release notes:
https://bugs.openjdk.java.net/projects/JDK/versions/18505
###### Things done
- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

```
~> nix-shell -p nox --run "nox-review wip"
Building in /run/user/1000/nox-review-99aar35t: alloy sweethome3d.textures-editor odpdown androidsdk_4_4 eclipses.eclipse-cpp-37 icedtea8_web isabelle idea.clion swt storm R alchemy tomcat_connectors sqldeveloper freenet seyren faust2alsa linphone eclipses.eclipse-sdk-431 faust2jaqt kodi eclipses.eclipse-sdk-44 eclipses.eclipse-sdk-45 pig springLobby jabref libmatthew_java faust2csound elasticsearchPlugins.elasticsearch_kopf twitterBootstrap jython eclipses.eclipse-sdk-422 weka sharedobjects smartgithg yed zdfmediathk bazel cassandra_1_2 eclipses.eclipse-platform trang erlangR17_javac kde4.cantor nco libreoffice python35Packages.udiskie python35Packages.rpy2 cassandra_2_0 davmail RhythmDelay plm idea.idea14-community cassandra idea.idea-ultimate azureus netbeans python27Packages.udiskie apache-jena-fuseki saxonb fop awstats libcollectdclient faust2jack collectd jing vue eclipses.eclipse-sdk-451 kodiPlain eclipses.eclipse-sdk-36 rascal perlPackages.InlineJava munin python27Packages.kazoo apache-jena ssvnc androidsdk pystringtemplate perlPackages.Autodia hadoop geoipjava minecraft classpath openjdk jclasslib areca atermjava vassal seleniumRCBin galen jedit ums opa elasticsearchPlugins.elasticsearch_analisys_lemmagen eclipses.eclipse-cpp-44 rWrapper idea.android-studio kde4.poxml frostwire selenium-server-standalone purePackages.faust idea.ruby-mine constant-detune-chorus idea.webstorm zgrviewer welkin zxing cfr jboss faust2firefox idea.phpstorm jbidwatcher jsonnet eclipses.eclipse-cpp-36 erlangR18_javac androidndk xtreemfs activator javaCup zookeeper python27Packages.taskflow aldor arduino-core foo-yc20 eclipses.eclipse-sdk-442 disorderfs python27Packages.rpy2 elasticsearchPlugins.search_guard abc boot python27Packages.neurotools VoiceOfFaust jdiskreport jruby groovy antlr gitAndTools.subgit zookeeper_mt marathon erlangR18_odbc_javac jzmq zap spring tomcat5 apktool plantuml belle-sip eclipses.eclipse-cpp-43 aspectj dbus_java selendroid elasticsearchPlugins.elasticsearch_river_jdbc asciidoc-full-with-plugins kodiPlugins.pvr-hts eclipses.eclipse-platform-45 openfire eid-viewer eclipses.eclipse-cpp-42 idea.idea-community crashplan freemind python35Packages.plantuml kotlin subsonic axis2 elasticsearch2 ino DisnixWebService josm idea.idea15-ultimate eclipses.eclipse-platform-451 rstudio LazyLimiter clooj faust2lv2 gpsprune hydraAntLogger clojure emscripten basex sbt zkfuse eclipses.eclipse-sdk-35 postgresql_jdbc idea.pycharm-community mesos opengrok elasticmq picolisp mediathekview elasticsearch gradle python27Packages.sphinxcontrib_plantuml faust scala_2_10 i2p leiningen CompBus briss kde4.kdesdk opentsdb aws_mturk_clt eclipses.eclipse-modeling-36 glance eclipses.eclipse-scala-sdk-40 octaveFull jitsi ditaa sweethome3d.furniture-editor maven elasticsearchPlugins.elasticsearch_river_twitter jjtraveler tuxguitar eclipses.eclipse-sdk-37 faust2alqt umlet smc logisim aacskeys eclipses.eclipse-sdk-421 CharacterCompressor python27Packages.zake jdk arduino spark erlangR17_odbc_javac antlr3 minecraft-server emem flashtool scala liquibase jre MBdistortion eclipses.eclipse-cpp-45 asciidoc-full closurecompiler rabbitmq-java-client swingsane dbvisualizer gradle25 unoconv mercury python35Packages.sphinxcontrib_plantuml neo4j sweethome3d.application libreoffice-still apacheKafka idea.pycharm-professional ec2_api_tools python27Packages.plantuml
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15178
base-commit: 21b667e066400ed91b40ffa00ce5b451a967f866
