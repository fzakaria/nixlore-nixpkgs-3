From: "sbruce" <sbruce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Updated atom to 1.0.10
Date: Fri, 04 Sep 2015 19:14:27 +0000
Message-ID: <9605.c137828804@nixpkgs.nixlore.dev>
In-Reply-To: <9605@nixpkgs.nixlore.dev>
References: <9605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9605#issuecomment-137828804
X-GitHub-Login: sbruce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry if I'm doing something wrong at my end, but I can't seem to duplicated the error you are seeing. Atom 1.0.10 has been working fine, on two of my machines. I've attached my build output below. Let me know if I'm missing something. 

I'm continuing to investigate, though.....

```
1] shaun@nixos> nix-env -f . -iA atom                                                                                            
installing ‘atom-1.0.10’
these derivations will be built:
  /nix/store/5qpgv4bh4v368cqh2pd35bqw2h4afmp6-atom-1.0.10.drv
building path(s) ‘/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10’
installing
post-installation fixup
patching ELF executables and libraries in /nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/bin/.atom-wrapped
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/bin/atom
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/bin/apm
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/libchromiumcontent.so
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/libgcrypt.so.11
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app.asar.unpacked/node_modules/symbols-view/vendor/ctags-win32.exe
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app.asar.unpacked/node_modules/symbols-view/vendor/ctags-darwin
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app.asar.unpacked/node_modules/symbols-view/vendor/ctags-linux
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/season/node_modules/cson-parser/node_modules/coffee-script/bin/coffee
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/season/node_modules/cson-parser/node_modules/coffee-script/bin/cake
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/season/node_modules/cson-parser/node_modules/coffee-script/lib/coffee-script/parser.js
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/season/bin/csonc
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/temp/node_modules/rimraf/bin.js
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/open/vendor/xdg-open
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/yargs/node_modules/window-size/cli.js
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/keytar/script/cibuild
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/asar-require/node_modules/asar/node_modules/mkdirp/bin/cmd.js
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/asar-require/node_modules/asar/node_modules/walkdir/test.sh
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/asar-require/node_modules/asar/bin/asar
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/async/lib/async.js
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/rimraf/bin.js
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/opener/opener.js
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/uid-number/get-uid-gid.js
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/columnify/node_modules/strip-ansi/cli.js
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/config-chain/index.js
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/mkdirp/bin/cmd.js
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/spdx/node_modules/spdx-license-ids/README.md
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/nopt/bin/nopt.js
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/node-gyp/node_modules/semver/bin/semver
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/node-gyp/gyp/gyptest.py
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/node-gyp/gyp/buildbot/buildbot_run.py
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/node-gyp/gyp/gyp.bat
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/node-gyp/gyp/samples/samples
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/node-gyp/gyp/gyp
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/node-gyp/gyp/pylib/gyp/__init__.py
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/node-gyp/gyp/pylib/gyp/input_test.py
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/node-gyp/gyp/pylib/gyp/MSVSSettings_test.py
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/node-gyp/gyp/pylib/gyp/common_test.py
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/node-gyp/gyp/pylib/gyp/mac_tool.py
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/node-gyp/gyp/pylib/gyp/generator/msvs_test.py
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/node-gyp/gyp/pylib/gyp/win_tool.py
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/node-gyp/gyp/pylib/gyp/easy_xml_test.py
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/node-gyp/gyp/pylib/gyp/flock_tool.py
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/node-gyp/gyp/gyp_main.py
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/node-gyp/gyp/tools/emacs/run-unit-tests.sh
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/node-gyp/gyp/tools/pretty_vcproj.py
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/node-gyp/gyp/tools/graphviz.py
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/node-gyp/gyp/tools/pretty_sln.py
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/node-gyp/gyp/tools/pretty_gyp.py
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/node-gyp/gyp/setup.py
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/which/bin/which
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/request/node_modules/hawk/node_modules/sntp/LICENSE
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/request/node_modules/hawk/node_modules/sntp/Makefile
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/request/node_modules/hawk/node_modules/sntp/index.js
missing ELF header
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/request/node_modules/hawk/node_modules/sntp/lib/index.js
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/request/node_modules/hawk/node_modules/sntp/README.md
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/request/node_modules/hawk/node_modules/cryptiles/LICENSE
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/request/node_modules/hawk/node_modules/cryptiles/Makefile
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/request/node_modules/hawk/node_modules/cryptiles/index.js
missing ELF header
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/request/node_modules/hawk/node_modules/cryptiles/lib/index.js
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/request/node_modules/hawk/node_modules/hoek/LICENSE
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/request/node_modules/hawk/node_modules/hoek/Makefile
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/request/node_modules/hawk/node_modules/hoek/index.js
missing ELF header
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/request/node_modules/hawk/node_modules/hoek/lib/escape.js
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/request/node_modules/hawk/node_modules/hoek/lib/index.js
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/request/node_modules/hawk/node_modules/hoek/README.md
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/request/node_modules/hawk/node_modules/hoek/images/hoek.png
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/request/node_modules/hawk/node_modules/boom/LICENSE
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/request/node_modules/hawk/node_modules/boom/lib/index.js
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/request/node_modules/hawk/node_modules/boom/README.md
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/request/node_modules/hawk/node_modules/boom/images/boom.png
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/request/node_modules/hawk/LICENSE
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/request/node_modules/hawk/lib/browser.js
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/request/node_modules/hawk/lib/client.js
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/request/node_modules/hawk/lib/index.js
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/request/node_modules/hawk/lib/utils.js
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/request/node_modules/hawk/lib/crypto.js
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/request/node_modules/hawk/lib/server.js
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/request/node_modules/hawk/README.md
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/request/node_modules/hawk/images/hawk.png
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/request/node_modules/hawk/images/logo.png
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/request/node_modules/form-data/node_modules/async/support/sync-package-managers.js
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/request/node_modules/http-signature/node_modules/ctype/tools/jsstyle
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/request/node_modules/http-signature/node_modules/ctype/tools/jsl.conf
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/request/node_modules/node-uuid/bin/uuid
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/request/node_modules/har-validator/bin/har-validator
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/request/index.js
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/request/release.sh
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/semver/bin/semver
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/bin/node-gyp-bin/node-gyp.cmd
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/bin/node-gyp-bin/node-gyp
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/bin/npm-cli.js
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/bin/npm
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/bin/read-package-json.js
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/configure
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/cli.js
missing ELF header
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/lib/utils/completion.sh
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/scripts/doc-build.sh
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/scripts/relocate.sh
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/scripts/update-authors.sh
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/scripts/clean-old.sh
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/scripts/index-build.js
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/scripts/install.sh
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/mv/node_modules/rimraf/bin.js
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/mv/node_modules/ncp/bin/ncp
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/ncp/bin/ncp
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/fs-plus/node_modules/rimraf/bin.js
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/bin/apm
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/bin/node
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/script/download-node.js
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/atom.sh
not an ELF executable
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/libnotify.so.4
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/libffmpegsumo.so
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/atom
gzipping man pages in /nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10
stripping (with flags -S) in /nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/bin 
strip:/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/bin/.atom-wrapped: File format not recognized
strip:/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/bin/atom: File format not recognized
strip:/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/bin/apm: File format not recognized
patching script interpreter paths in /nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/bin/.atom-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/548wfw1i43glkx8lkyjmbg59h6127qky-bash-4.3-p39/bin/bash  "
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/open/vendor/xdg-open: interpreter directive changed from "/bin/sh" to "/nix/store/548wfw1i43glkx8lkyjmbg59h6127qky-bash-4.3-p39/bin/sh  "
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/keytar/script/cibuild: interpreter directive changed from "/bin/bash" to "/nix/store/548wfw1i43glkx8lkyjmbg59h6127qky-bash-4.3-p39/bin/bash  "
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/asar-require/node_modules/asar/node_modules/walkdir/test.sh: interpreter directive changed from "/bin/sh" to "/nix/store/548wfw1i43glkx8lkyjmbg59h6127qky-bash-4.3-p39/bin/sh  "
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/node-gyp/gyp/gyp: interpreter directive changed from "/bin/sh" to "/nix/store/548wfw1i43glkx8lkyjmbg59h6127qky-bash-4.3-p39/bin/sh  "
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/node-gyp/gyp/tools/emacs/run-unit-tests.sh: interpreter directive changed from "/bin/sh" to "/nix/store/548wfw1i43glkx8lkyjmbg59h6127qky-bash-4.3-p39/bin/sh  "
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/node_modules/request/release.sh: interpreter directive changed from "/bin/sh" to "/nix/store/548wfw1i43glkx8lkyjmbg59h6127qky-bash-4.3-p39/bin/sh  "
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/bin/node-gyp-bin/node-gyp: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/548wfw1i43glkx8lkyjmbg59h6127qky-bash-4.3-p39/bin/sh "
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/bin/npm: interpreter directive changed from "/bin/sh" to "/nix/store/548wfw1i43glkx8lkyjmbg59h6127qky-bash-4.3-p39/bin/sh  "
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/configure: interpreter directive changed from "/bin/bash" to "/nix/store/548wfw1i43glkx8lkyjmbg59h6127qky-bash-4.3-p39/bin/bash  "
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/lib/utils/completion.sh: interpreter directive changed from "/bin/bash" to "/nix/store/548wfw1i43glkx8lkyjmbg59h6127qky-bash-4.3-p39/bin/bash  "
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/scripts/doc-build.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/548wfw1i43glkx8lkyjmbg59h6127qky-bash-4.3-p39/bin/bash "
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/scripts/relocate.sh: interpreter directive changed from "/bin/bash" to "/nix/store/548wfw1i43glkx8lkyjmbg59h6127qky-bash-4.3-p39/bin/bash  "
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/scripts/update-authors.sh: interpreter directive changed from "/bin/sh" to "/nix/store/548wfw1i43glkx8lkyjmbg59h6127qky-bash-4.3-p39/bin/sh  "
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/scripts/clean-old.sh: interpreter directive changed from "/bin/bash" to "/nix/store/548wfw1i43glkx8lkyjmbg59h6127qky-bash-4.3-p39/bin/bash  "
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/node_modules/npm/scripts/install.sh: interpreter directive changed from "/bin/sh" to "/nix/store/548wfw1i43glkx8lkyjmbg59h6127qky-bash-4.3-p39/bin/sh  "
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/apm/bin/apm: interpreter directive changed from "/bin/bash" to "/nix/store/548wfw1i43glkx8lkyjmbg59h6127qky-bash-4.3-p39/bin/bash  "
/nix/store/3bia8pf1mjjy0nrj5j9hrcp4908l3hm9-atom-1.0.10/share/atom/resources/app/atom.sh: interpreter directive changed from "/bin/bash" to "/nix/store/548wfw1i43glkx8lkyjmbg59h6127qky-bash-4.3-p39/bin/bash  "
building path(s) ‘/nix/store/01mnp073q8y9yyjvgl0dspisalhjysgr-user-environment’
created 380 symlinks in user environment
```
