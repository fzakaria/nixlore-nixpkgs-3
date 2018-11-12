From: "jeremie-lesage" <jeremie-lesage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rambox: 0.6.1 -> 0.6.2
Date: Mon, 12 Nov 2018 11:07:23 +0000
Message-ID: <50262.c437841310@nixpkgs.nixlore.dev>
In-Reply-To: <50262@nixpkgs.nixlore.dev>
References: <50262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50262#issuecomment-437841310
X-GitHub-Login: jeremie-lesage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got this error with rambox-0.6.1
```
building '/nix/store/m14qmj6wk26cfk4i59x63wfg33c9l1ja-SenchaCmd-6.6.0.13-linux-amd64.sh.zip.drv'...

trying https://cdn.sencha.com/cmd/6.6.0.13/no-jre/SenchaCmd-6.6.0.13-linux-amd64.sh.zip
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 85.5M  100 85.5M    0     0  5480k      0  0:00:15  0:00:15 --:--:-- 5183k
building '/nix/store/2g11q8p52csggdrp29p9rjl21c13wpsk-source.drv'...

trying https://github.com/saenzramiro/rambox/archive/0.6.1.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   133    0   133    0     0    420      0 --:--:-- --:--:-- --:--:--   419
100   134    0   134    0     0    191      0 --:--:-- --:--:-- --:--:--   191
100 22.7M    0 22.7M    0     0  2585k      0 --:--:--  0:00:09 --:--:-- 3433k
unpacking source archive /tmp/nix-build-source.drv-0/0.6.1.tar.gz
building '/nix/store/x1980470v4nvak33nbqlm9kkqsq5p3qm-sencha-bare-6.6.0.13.drv'...
unpacking sources
unpacking source archive /nix/store/3jq720ymwfnjspc28a43p9mr2q1294ks-SenchaCmd-6.6.0.13-linux-amd64.sh.zip
source root is .
setting SOURCE_DATE_EPOCH to timestamp 1528368918 of file ./SenchaCmd-6.6.0.13-linux-amd64.sh
patching sources
configuring
building
no Makefile, doing nothing
installing
Starting Installer ...
Fontconfig warning: "/etc/fonts/fonts.conf", line 5: unknown element "its:rules"
Fontconfig warning: "/etc/fonts/fonts.conf", line 6: unknown element "its:translateRule"
Fontconfig error: "/etc/fonts/fonts.conf", line 6: invalid attribute 'translate'
Fontconfig error: "/etc/fonts/fonts.conf", line 6: invalid attribute 'selector'
Fontconfig error: "/etc/fonts/fonts.conf", line 7: invalid attribute 'xmlns:its'
Fontconfig error: "/etc/fonts/fonts.conf", line 7: invalid attribute 'version'
Fontconfig warning: "/etc/fonts/fonts.conf", line 9: unknown element "description"
Fontconfig error: Cannot load config file from /etc/fonts/fonts.conf
The installation directory has been set to /nix/store/4648mv8if12ad8h68ighl1k0ph97hlfr-sencha-bare-6.6.0.13.
Extracting files ...
Finishing installation ...
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4648mv8if12ad8h68ighl1k0ph97hlfr-sencha-bare-6.6.0.13
shrinking /nix/store/4648mv8if12ad8h68ighl1k0ph97hlfr-sencha-bare-6.6.0.13/bin/linux-x64/phantomjs/phantomjs
shrinking /nix/store/4648mv8if12ad8h68ighl1k0ph97hlfr-sencha-bare-6.6.0.13/bin/linux-x64/vcdiff/vcdiff
shrinking /nix/store/4648mv8if12ad8h68ighl1k0ph97hlfr-sencha-bare-6.6.0.13/bin/linux-x64/node/node
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4648mv8if12ad8h68ighl1k0ph97hlfr-sencha-bare-6.6.0.13/lib  /nix/store/4648mv8if12ad8h68ighl1k0ph97hlfr-sencha-bare-6.6.0.13/bin 
patching script interpreter paths in /nix/store/4648mv8if12ad8h68ighl1k0ph97hlfr-sencha-bare-6.6.0.13
/nix/store/4648mv8if12ad8h68ighl1k0ph97hlfr-sencha-bare-6.6.0.13/sencha: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /tmp/nix-build-sencha-bare-6.6.0.13.drv-1 in /nix/store/4648mv8if12ad8h68ighl1k0ph97hlfr-sencha-bare-6.6.0.13...
building '/nix/store/gvmqm4ln0asdypdqwhkywwi5ihsfzkx4-node_modules.drv'...
npm WARN using --force I sure hope you know what you are doing.
added 158 packages from 137 contributors and audited 2671 packages in 3.783s
found 4 vulnerabilities (2 low, 2 high)
  run `npm audit fix` to fix them, or `npm audit` for details
fixed-output derivation produced path '/nix/store/a2k3r60q5q5qqdffwvzpv5aiqhd23qad-node_modules' with sha256 hash '0mg1ilz65qyxgh5zg1f8fhx7ygz10w8ifamflpwbk8mrvqpkjlvr' instead of the expected hash '0hbw47653wh159c34f0rlj3p7xy0lvsyp0wh2hl35kv3fnsfbbm0'
cannot build derivation '/nix/store/554gh4926hm52s7kmimb751f7z7b345d-rambox-bare-0.6.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/nsg74qbzn9lyw79g30iminxsmwhixx3k-rambox-0.6.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/nsg74qbzn9lyw79g30iminxsmwhixx3k-rambox-0.6.1.drv' failed
```

Sorry if I do it wrong
