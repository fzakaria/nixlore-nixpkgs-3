From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msgpack-cxx: enable structuredAttrs, add cmakeConfigModules/hasCmakeConfigModules
Date: Wed, 23 Dec 2026 23:26:06 +0000
Message-ID: <597970.c8012902592@nixpkgs.nixlore.dev>
In-Reply-To: <597970@nixpkgs.nixlore.dev>
References: <597970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597970#issuecomment-8012902592
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 597970`
Commit: `06fe6cf1a7bd154bd94f88c9935961f7b8060a55`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- nanomq

  ❌ 91 packages failed to build:

- amarok
- automysqlbackup
- avogadro2
- avogadrolibs
- ecapture
- foundationdb
- jami
- kdePackages.akonadi
- kdePackages.akonadi-calendar
- kdePackages.akonadi-calendar-tools
- kdePackages.akonadi-contacts
- kdePackages.akonadi-import-wizard
- kdePackages.akonadi-mime
- kdePackages.akonadi-search
- kdePackages.akonadiconsole
- kdePackages.akregator
- kdePackages.calendarsupport
- kdePackages.eventviews
- kdePackages.grantlee-editor
- kdePackages.incidenceeditor
- kdePackages.kaddressbook
- kdePackages.kalarm
- kdePackages.kdepim-addons
- kdePackages.kdepim-runtime
- kdePackages.kgpg
- kdePackages.kleopatra
- kdePackages.kmail
- kdePackages.kmail-account-wizard
- kdePackages.kontact
- kdePackages.korganizer
- kdePackages.libgravatar
- kdePackages.libksieve
- kdePackages.mailcommon
- kdePackages.mailimporter
- kdePackages.mbox-importer
- kdePackages.merkuro
- kdePackages.messagelib
- kdePackages.pim-data-exporter
- kdePackages.pim-sieve-editor
- kdePackages.pimcommon
- kdePackages.zanshin
- kmymoney
- koboldcpp-rocm
- linuxKernel.packages.linux_6_1.ecapture
- linuxKernel.packages.linux_6_12.ecapture
- linuxPackages.ecapture (linuxKernel.packages.linux_6_18.ecapture)
- linuxKernel.packages.linux_6_6.ecapture
- linuxKernel.packages.linux_7_3.ecapture
- linuxPackages_xanmod.ecapture (linuxKernel.packages.linux_xanmod.ecapture)
- linuxPackages_xanmod_latest.ecapture (linuxKernel.packages.linux_xanmod_latest.ecapture, linuxPackages_xanmod_stable.ecapture)
- linuxPackages_zen.ecapture (linuxKernel.packages.linux_zen.ecapture)
- linuxPackages_latest.ecapture
- llama-cpp-rocm
- magma (magma-hip)
- mariadb (mariadb_114)
- mariadb-embedded
- mariadb_1011
- mariadb_118
- mvoice
- ocamlPackages.caqti-driver-mariadb (ocamlPackages_latest.caqti-driver-mariadb)
- ocamlPackages.mariadb (ocamlPackages_latest.mariadb)
- ocsp-server
- ollama-rocm
- opensplatWithRocm
- pam_mysql
- pymol
- python313Packages.amd-aiter
- python313Packages.foundationdb
- python313Packages.torchWithRocm
- python314Packages.amd-aiter
- python314Packages.foundationdb
- python314Packages.torchWithRocm
- rocmPackages.hipblas
- rocmPackages.hipblaslt
- rocmPackages.hipsolver
- rocmPackages.hipsparse
- rocmPackages.hipsparselt
- rocmPackages.migraphx
- rocmPackages.miopen (rocmPackages.miopen-hip)
- rocmPackages.mivisionx (rocmPackages.mivisionx-hip)
- rocmPackages.rocalution
- rocmPackages.rocblas
- rocmPackages.rocsolver
- rocmPackages.rocsparse
- snipe-it
- sogo
- sope
- stable-diffusion-cpp-rocm
- voxtype-hip
- zluda
- zoneminder

  ✅ 5 packages built:

- mmtf-cpp
- msgpack-cxx
- novalist
- opendht
- toppra

---

Error logs: `x86_64-linux`

foundationdb
<pre>-- /build/source /build/source/build
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Looking for stdatomic.h
-- Looking for stdatomic.h - found
-- Looking for DTRACE_PROBE
-- Looking for DTRACE_PROBE - not found
-- Looking for aligned_alloc
-- Looking for aligned_alloc - found
-- Has aligned_alloc: 1
-- Found jemalloc: /nix/store/hbllcizfyq1jy9bwix15lbrq14rvbckh-jemalloc-5.4.0/include (found suitable version &quot;5.4.0-0-g0000000000000000000000000000000000000000&quot;, minimum required is &quot;5.3.0&quot;)
-- Found ZLIB: /nix/store/a355iqyh4f55dya7p99dvh8bxhp9haph-zlib-1.4/lib/libz.so (found version &quot;1.4&quot;)
-- Found OpenSSL: /nix/store/8znaafghfjkhixmnbvmc8f1lnziha4i1-openssl-3.5.9/lib/libcrypto.so (found version &quot;3.5.9&quot;)
-- Found Python3: /nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/bin/python3.14 (found version &quot;3.14.10&quot;) found components: Interpreter
-- Found JNI: /nix/store/riggdjaxhxdg4xglph67i55g8kwndv8l-openjdk-21.0.13.1+2/include (Required is at least version &quot;1.8&quot;) found components: AWT JVM
-- Found Java: /nix/store/riggdjaxhxdg4xglph67i55g8kwndv8l-openjdk-21.0.13.1+2/lib/openjdk/bin/java (found suitable version &quot;21.0.13&quot;, minimum required is &quot;1.8&quot;) found components: Development
-- Current git version
-- FDB_INSTALL_DIRS -&gt; BIN;SBIN;LIB;FDBMONITOR;INCLUDE;ETC;LOG;DATA;BACKUPAGENT
-- Using g++ version of boost::context boost::filesystem and boost::iostreams</pre>

mariadb
<pre>[ 12%] Linking C shared library libmariadb.so
[ 12%] Built target mariadbclient
[ 12%] Generating lex_hash.h
[ 12%] Generating lex_token.h
[ 12%] [BISON][gen_oracle_cc_hh] Building parser with bison 3.8.2
[ 12%] Building CXX object storage/rocksdb/CMakeFiles/rocksdblib.dir/rocksdb/db/blob/blob_garbage_meter.cc.o
[ 12%] Built target libmariadb
[ 12%] Generating mariadb_fix_privilege_tables_sql.c
[ 12%] Built target GenFixPrivs
[ 12%] Building C object mysys/CMakeFiles/mysys.dir/array.c.o
[ 12%] Building C object storage/mroonga/vendor/groonga/lib/CMakeFiles/libgroonga.dir/ii.c.o
[ 12%] Building C object mysys/CMakeFiles/mysys.dir/charset-def.c.o
[ 12%] Building CXX object wsrep-lib/src/CMakeFiles/wsrep-lib.dir/connection_monitor_service_v1.cpp.o
[ 12%] Building C object mysys/CMakeFiles/mysys.dir/charset.c.o
[ 12%] Building CXX object wsrep-lib/src/CMakeFiles/wsrep-lib.dir/event_service_v1.cpp.o
[ 12%] Building CXX object storage/rocksdb/CMakeFiles/rocksdblib.dir/rocksdb/db/blob/blob_log_format.cc.o
[ 12%] Building C object storage/mroonga/vendor/groonga/lib/CMakeFiles/libgroonga.dir/index_column.c.o
[ 12%] Building CXX object storage/rocksdb/CMakeFiles/rocksdblib.dir/rocksdb/db/blob/blob_log_sequential_reader.cc.o
[ 12%] Building C object storage/mroonga/vendor/groonga/lib/CMakeFiles/libgroonga.dir/io.c.o
[ 12%] Building C object mysys/CMakeFiles/mysys.dir/my_default.c.o</pre>

mariadb-embedded
<pre>[ 13%] Built target SYM_libmysqlclient.a
[ 13%] Building CXX object storage/rocksdb/CMakeFiles/rocksdblib.dir/rocksdb/db/builder.cc.o
[ 13%] Generating libmysqlclient_r.a
[ 13%] Built target SYM_libmysqlclient_r.a
[ 13%] Building CXX object storage/rocksdb/CMakeFiles/rocksdblib.dir/rocksdb/db/c.cc.o
[ 13%] Building CXX object storage/rocksdb/CMakeFiles/rocksdblib.dir/rocksdb/db/column_family.cc.o
[ 13%] Building CXX object storage/rocksdb/CMakeFiles/rocksdblib.dir/rocksdb/db/compaction/compaction.cc.o
[ 13%] Building C object mysys/CMakeFiles/mysys.dir/my_default.c.o
[ 13%] Built target GenServerSource
[ 13%] Generating libmariadb.a
[ 13%] Built target SYM_libmariadb.a
[ 13%] Generating libmysqlclient.so
[ 13%] Built target SYM_libmysqlclient.so
[ 13%] Generating libmysqlclient_r.so
[ 13%] Built target SYM_libmysqlclient_r.so
[ 13%] Building CXX object wsrep-lib/src/CMakeFiles/wsrep-lib.dir/server_state.cpp.o
[ 13%] Building CXX object storage/rocksdb/CMakeFiles/rocksdblib.dir/rocksdb/db/compaction/compaction_iterator.cc.o
[ 13%] Building C object mysys/CMakeFiles/mysys.dir/get_password.c.o
[ 13%] Building CXX object wsrep-lib/src/CMakeFiles/wsrep-lib.dir/sr_key_set.cpp.o
[ 13%] Building C object mysys/CMakeFiles/mysys.dir/errors.c.o</pre>

mariadb_1011
<pre>  142 |   snprintf((dest), (n), __VA_ARGS__)
      |                         ^~~~~~~~~~~
/build/mariadb-10.11.20/storage/mroonga/vendor/groonga/lib/io.c:1528:7: note: in expansion of macro &#x27;SERR&#x27;
 1528 |       SERR(&quot;[io][corrupt] used path doesn&#x27;t exist: &lt;%s&gt;&quot;,
      |       ^~~~
/build/mariadb-10.11.20/storage/mroonga/vendor/groonga/lib/io.c:1528:53: note: format string is defined here
 1528 |       SERR(&quot;[io][corrupt] used path doesn&#x27;t exist: &lt;%s&gt;&quot;,
      |                                                     ^~
In function &#x27;snprintf&#x27;,
    inlined from &#x27;grn_io_is_corrupt&#x27; at /build/mariadb-10.11.20/storage/mroonga/vendor/groonga/lib/io.c:1528:7:
/nix/store/s6ggsikd0cy3qn71wymac3lfd5mxab5f-glibc-2.44-79-dev/include/bits/stdio2.h:68:10: note: &#x27;__builtin___snprintf_chk&#x27; output between 42 and 4137 bytes into a destination of size 1024
   68 |   return __builtin___snprintf_chk (__s, __n, __USE_FORTIFY_LEVEL - 1,
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   69 |                                    __glibc_objsize (__s), __fmt,
      |                                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   70 |                                    __va_arg_pack ());
      |                                    ~~~~~~~~~~~~~~~~~
[ 19%] Building C object storage/mroonga/vendor/groonga/lib/CMakeFiles/libgroonga.dir/normalizer.c.o
[ 19%] Building C object mysys/CMakeFiles/mysys.dir/my_default.c.o
[ 20%] Building CXX object wsrep-lib/src/CMakeFiles/wsrep-lib.dir/streaming_context.cpp.o</pre>

mariadb_118
<pre>In function &#x27;snprintf&#x27;,
    inlined from &#x27;grn_table_select_index&#x27; at /build/mariadb-11.8.10/storage/mroonga/vendor/groonga/lib/expr.c:6795:11:
/nix/store/s6ggsikd0cy3qn71wymac3lfd5mxab5f-glibc-2.44-79-dev/include/bits/stdio2.h:68:10: note: &#x27;__builtin___snprintf_chk&#x27; output between 23 and 4118 bytes into a destination of size 4096
   68 |   return __builtin___snprintf_chk (__s, __n, __USE_FORTIFY_LEVEL - 1,
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   69 |                                    __glibc_objsize (__s), __fmt,
      |                                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   70 |                                    __va_arg_pack ());
      |                                    ~~~~~~~~~~~~~~~~~
[ 17%] Building C object mysys/CMakeFiles/mysys.dir/mf_iocache2.c.o
[ 17%] Building CXX object storage/rocksdb/CMakeFiles/rocksdblib.dir/rocksdb/db/blob/prefetch_buffer_collection.cc.o
[ 17%] Building CXX object wsrep-lib/src/CMakeFiles/wsrep-lib.dir/exception.cpp.o
[ 17%] Building CXX object wsrep-lib/src/CMakeFiles/wsrep-lib.dir/gtid.cpp.o
[ 17%] Building C object mysys/CMakeFiles/mysys.dir/mf_keycache.c.o
[ 17%] Building CXX object wsrep-lib/src/CMakeFiles/wsrep-lib.dir/id.cpp.o
[ 17%] Building CXX object wsrep-lib/src/CMakeFiles/wsrep-lib.dir/key.cpp.o
[ 17%] Building CXX object storage/rocksdb/CMakeFiles/rocksdblib.dir/rocksdb/db/builder.cc.o
[ 17%] Built target libmariadb
[ 17%] Building C object storage/mroonga/vendor/groonga/lib/CMakeFiles/libgroonga.dir/index_column.c.o
[ 17%] Building CXX object wsrep-lib/src/CMakeFiles/wsrep-lib.dir/logger.cpp.o</pre>

mvoice
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/0pyz2yqh3dicxn8sgiqgbvp052rxm42h-bash-5.3p20/bin/bash BASEDIR=\$\(out\) CFGDIR=.config/mvoice DEBUG=false USE44100=false USE_DHT=true
cp example.mk mvoice.mk
make -C po
make[1]: Entering directory &#x27;/build/source/po&#x27;
for lang in it; do \
  msgfmt $lang.po --output=$lang.mo; \
done
make[1]: Leaving directory &#x27;/build/source/po&#x27;
g++ -W -std=c++17 -Icodec2 -DCFGDIR=\&quot;.config/mvoice\&quot; -DBASEDIR=\&quot;/nix/store/jr6m9q2cczr74pl0j5pww32gy8n6paal-mvoice-0-unstable-2025-09-19\&quot; `fltk-config --cxxflags` -MMD -c AboutDlg.cpp -o AboutDlg.o
g++ -W -std=c++17 -Icodec2 -DCFGDIR=\&quot;.config/mvoice\&quot; -DBASEDIR=\&quot;/nix/store/jr6m9q2cczr74pl0j5pww32gy8n6paal-mvoice-0-unstable-2025-09-19\&quot; `fltk-config --cxxflags` -MMD -c AudioManager.cpp -o AudioManager.o
g++ -W -std=c++17 -Icodec2 -DCFGDIR=\&quot;.config/mvoice\&quot; -DBASEDIR=\&quot;/nix/store/jr6m9q2cczr74pl0j5pww32gy8n6paal-mvoice-0-unstable-2025-09-19\&quot; `fltk-config --cxxflags` -MMD -c Base.cpp -o Base.o
g++ -W -std=c++17 -Icodec2 -DCFGDIR=\&quot;.config/mvoice\&quot; -DBASEDIR=\&quot;/nix/store/jr6m9q2cczr74pl0j5pww32gy8n6paal-mvoice-0-unstable-2025-09-19\&quot; `fltk-config --cxxflags` -MMD -c Callsign.cpp -o Callsign.o
g++ -W -std=c++17 -Icodec2 -DCFGDIR=\&quot;.config/mvoice\&quot; -DBASEDIR=\&quot;/nix/store/jr6m9q2cczr74pl0j5pww32gy8n6paal-mvoice-0-unstable-2025-09-19\&quot; `fltk-config --cxxflags` -MMD -c Configure.cpp -o Configure.o
g++ -W -std=c++17 -Icodec2 -DCFGDIR=\&quot;.config/mvoice\&quot; -DBASEDIR=\&quot;/nix/store/jr6m9q2cczr74pl0j5pww32gy8n6paal-mvoice-0-unstable-2025-09-19\&quot; `fltk-config --cxxflags` -MMD -c CRC.cpp -o CRC.o
g++ -W -std=c++17 -Icodec2 -DCFGDIR=\&quot;.config/mvoice\&quot; -DBASEDIR=\&quot;/nix/store/jr6m9q2cczr74pl0j5pww32gy8n6paal-mvoice-0-unstable-2025-09-19\&quot; `fltk-config --cxxflags` -MMD -c M17Gateway.cpp -o M17Gateway.o
g++ -W -std=c++17 -Icodec2 -DCFGDIR=\&quot;.config/mvoice\&quot; -DBASEDIR=\&quot;/nix/store/jr6m9q2cczr74pl0j5pww32gy8n6paal-mvoice-0-unstable-2025-09-19\&quot; `fltk-config --cxxflags` -MMD -c M17RouteMap.cpp -o M17RouteMap.o
g++ -W -std=c++17 -Icodec2 -DCFGDIR=\&quot;.config/mvoice\&quot; -DBASEDIR=\&quot;/nix/store/jr6m9q2cczr74pl0j5pww32gy8n6paal-mvoice-0-unstable-2025-09-19\&quot; `fltk-config --cxxflags` -MMD -c MainWindow.cpp -o MainWindow.o</pre>

rocmPackages.hipblaslt
<pre>AV_UserArgs.yaml.zst : 4.25 MiB...
AV_UserArgs.yaml.zst : 4.38 MiB...
AV_UserArgs.yaml.zst : 4.50 MiB...
AV_UserArgs.yaml.zst : 4.62 MiB...
AV_UserArgs.yaml.zst : 4.75 MiB...
AV_UserArgs.yaml.zst : 4.88 MiB...
AV_UserArgs.yaml.zst : 5.00 MiB...
AV_UserArgs.yaml.zst : 5.12 MiB...
AV_UserArgs.yaml.zst : 5.20 MiB...
AV_UserArgs.yaml.zst : 5.32 MiB...
AV_UserArgs.yaml.zst : 5.45 MiB...
AV_UserArgs.yaml.zst : 5.57 MiB...
AV_UserArgs.yaml.zst : 5.70 MiB...

./library/src/amd_detail/rocblaslt/src/Tensile/Logic/asm_full/aquavanjaram/gfx942_80cu/GridBased/aquavanjaram_Cijk_Alik_Bljk_BBS_BH_Bias_HAS_SAV_UserArgs.yaml.zst: 6016022 bytes

AV_UserArgs.yaml.zst : 0 B...
AV_UserArgs.yaml.zst : 128 KiB...

./library/src/amd_detail/rocblaslt/src/Tensile/Logic/asm_full/aquavanjaram/gfx942_80cu/GridBased/aquavanjaram_Cijk_Alik_Bjlk_S_MX_B_Bias_HA_SAV_UserArgs.yaml.zst: 1688536 bytes </pre>
