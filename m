From: "clojurians-org" <clojurians-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: oracle-xe install error
Date: Wed, 26 Sep 2018 05:46:32 +0000
Message-ID: <47383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47383
X-GitHub-Login: clojurians-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i need oracle sqlldr to load data, so i install oracle-xe-11.2.0.
but some error occur.

## Issue description
```shell
warning: there are multiple derivations named 'oracle-xe-11.2.0'; using the first one
installing 'oracle-xe-11.2.0'
these derivations will be built:
  /nix/store/r6h4llbr8a2bh8j075hbffqgf1m9nbri-oracle-xe-11.2.0.drv
building '/nix/store/r6h4llbr8a2bh8j075hbffqgf1m9nbri-oracle-xe-11.2.0.drv'...
unpacking sources
unpacking source archive /nix/store/d3xwq11rwy1w0nvi01k4rhf9hmd0kr21-oracle-xe-11.2.0-1.0.x86_64.rpm
./etc/init.d/oracle-xe
./u01/app/oracle/product/11.2.0/xe/apex
./u01/app/oracle/product/11.2.0/xe/apex/apxchpwd.sql
./u01/app/oracle/product/11.2.0/xe/apex/apxconf.sql
./u01/app/oracle/product/11.2.0/xe/xdk/mesg/lsxzhs.msb
./usr/share/applications/oraclexe-backup.desktop
...
./usr/share/pixmaps/oraclexe-stopdatabase.png
1156280 blocks
source root is oracle-xe-11.2.0
/nix/store/15kgcm8hnd99p7plqzx7p4lcr2jni4df-set-source-date-epoch-to-latest.sh: line 13: [: : integer expression expected
patching sources
configuring
no configure script, doing nothing
building
u01/app/oracle/product/11.2.0/xe/rdbms/install/rdbms/obsprm.sh
not an ELF executable
u01/app/oracle/product/11.2.0/xe/rdbms/install/rdbms/verf_grp.sh
not an ELF executable
u01/app/oracle/product/11.2.0/xe/rdbms/install/rdbms/shutdown.sh
not an ELF executable
u01/app/oracle/product/11.2.0/xe/odbc/utl/odbc_update_ini.sh
not an ELF executable
u01/app/oracle/product/11.2.0/xe/network/install/sqlnet/setowner.sh
not an ELF executable
u01/app/oracle/product/11.2.0/xe/bin/loadpsp
u01/app/oracle/product/11.2.0/xe/bin/ctxload
u01/app/oracle/product/11.2.0/xe/bin/dbfsize
u01/app/oracle/product/11.2.0/xe/bin/tnslsnr
u01/app/oracle/product/11.2.0/xe/bin/extproc
u01/app/oracle/product/11.2.0/xe/bin/dbhome
not an ELF executable
u01/app/oracle/product/11.2.0/xe/bin/oracle_env.sh
not an ELF executable
u01/app/oracle/product/11.2.0/xe/bin/expdp
u01/app/oracle/product/11.2.0/xe/bin/unzip
u01/app/oracle/product/11.2.0/xe/bin/trcroute
u01/app/oracle/product/11.2.0/xe/bin/rman
u01/app/oracle/product/11.2.0/xe/bin/zip
u01/app/oracle/product/11.2.0/xe/bin/oracle
u01/app/oracle/product/11.2.0/xe/bin/ott
not an ELF executable
u01/app/oracle/product/11.2.0/xe/bin/nls_lang.sh
not an ELF executable
u01/app/oracle/product/11.2.0/xe/bin/dgmgrl
u01/app/oracle/product/11.2.0/xe/bin/adapters
not an ELF executable
u01/app/oracle/product/11.2.0/xe/bin/oraenv
not an ELF executable
u01/app/oracle/product/11.2.0/xe/bin/lsnrctl
u01/app/oracle/product/11.2.0/xe/bin/cursize
u01/app/oracle/product/11.2.0/xe/bin/sysresv
u01/app/oracle/product/11.2.0/xe/bin/createdb.sh
not an ELF executable
u01/app/oracle/product/11.2.0/xe/bin/oracle_env.csh
not an ELF executable
u01/app/oracle/product/11.2.0/xe/bin/impdp
u01/app/oracle/product/11.2.0/xe/bin/ctxlc
u01/app/oracle/product/11.2.0/xe/bin/osh
u01/app/oracle/product/11.2.0/xe/bin/dbfs_client
u01/app/oracle/product/11.2.0/xe/bin/dumpsga
u01/app/oracle/product/11.2.0/xe/bin/wrap
u01/app/oracle/product/11.2.0/xe/bin/maxmem
u01/app/oracle/product/11.2.0/xe/bin/sqlldr
u01/app/oracle/product/11.2.0/xe/bin/sqlplus
u01/app/oracle/product/11.2.0/xe/bin/extjobo
u01/app/oracle/product/11.2.0/xe/bin/orapwd
u01/app/oracle/product/11.2.0/xe/bin/mapsga
u01/app/oracle/product/11.2.0/xe/bin/imp
u01/app/oracle/product/11.2.0/xe/bin/tnsping
u01/app/oracle/product/11.2.0/xe/bin/kgmgr
u01/app/oracle/product/11.2.0/xe/bin/osdbagrp
u01/app/oracle/product/11.2.0/xe/bin/nid
u01/app/oracle/product/11.2.0/xe/bin/dbv
u01/app/oracle/product/11.2.0/xe/bin/dg4odbc
u01/app/oracle/product/11.2.0/xe/bin/extjob
u01/app/oracle/product/11.2.0/xe/bin/oradism
u01/app/oracle/product/11.2.0/xe/bin/lxchknlb
u01/app/oracle/product/11.2.0/xe/bin/exp
u01/app/oracle/product/11.2.0/xe/bin/ctxkbtc
u01/app/oracle/product/11.2.0/xe/bin/tkprof
u01/app/oracle/product/11.2.0/xe/config/scripts/sqlplus.sh
not an ELF executable
u01/app/oracle/product/11.2.0/xe/config/scripts/restoredatabase.sh
not an ELF executable
u01/app/oracle/product/11.2.0/xe/config/scripts/stopdb.sh
not an ELF executable
u01/app/oracle/product/11.2.0/xe/config/scripts/backupdatabase.sh
not an ELF executable
u01/app/oracle/product/11.2.0/xe/config/scripts/readdocumentation.sh
not an ELF executable
u01/app/oracle/product/11.2.0/xe/config/scripts/XE.sh
not an ELF executable
u01/app/oracle/product/11.2.0/xe/config/scripts/gotoonlineforum.sh
not an ELF executable
u01/app/oracle/product/11.2.0/xe/config/scripts/gettingstarted.sh
not an ELF executable
u01/app/oracle/product/11.2.0/xe/config/scripts/restore.sh
not an ELF executable
u01/app/oracle/product/11.2.0/xe/config/scripts/backup.sh
not an ELF executable
u01/app/oracle/product/11.2.0/xe/config/scripts/runsqlplus.sh
not an ELF executable
u01/app/oracle/product/11.2.0/xe/config/scripts/stopall.sh
not an ELF executable
u01/app/oracle/product/11.2.0/xe/config/scripts/startdb.sh
not an ELF executable
u01/app/oracle/product/11.2.0/xe/config/scripts/registerforonlineforum.sh
not an ELF executable
installing

Builder called die: Cannot wrap '/nix/store/gj3azgqsj4v3maday3nkgbz182z6yw78-oracle-xe-11.2.0/libexec/oracle/bin/oracle_env.csh' because it is not an executable file
Backtrace:
7 assertExecutable /nix/store/6ra6yavm6jdll4744i7w9nwfqrcm1bmn-hook/nix-support/setup-hook
36 makeWrapper /nix/store/6ra6yavm6jdll4744i7w9nwfqrcm1bmn-hook/nix-support/setup-hook
1225 genericBuild /nix/store/3ch9lc8by88b2xx16cnyx5lrdl9lfxc2-stdenv/setup
2 main /nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh

builder for '/nix/store/r6h4llbr8a2bh8j075hbffqgf1m9nbri-oracle-xe-11.2.0.drv' failed with exit code 1
error: build of '/nix/store/r6h4llbr8a2bh8j075hbffqgf1m9nbri-oracle-xe-11.2.0.drv' failed

```


### Steps to reproduce

nix-env -i oracle-xe-11.2.0

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.55, NixOS, 18.03.132865.411cc559c05 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.03, nixos-unstable"`
 - channels(larluo): `"nixpkgs-19.03pre151875.7c1b85cf6de"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47383
