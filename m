From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iasl: 20180313 -> 20180629
Date: Tue, 18 Sep 2018 16:34:44 +0000
Message-ID: <46272.c422462472@nixpkgs.nixlore.dev>
In-Reply-To: <46272@nixpkgs.nixlore.dev>
References: <46272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46272#issuecomment-422462472
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46272&attempt_id=e2d84d95-a9d4-4584-98a8-a63dcd68d948)

Attempted: virtualbox

Partial log (click to expand)
```
shrinking /nix/store/krax6fgrmah9zgzz0bfjn77rdbjl5xjp-virtualbox-5.2.14/libexec/virtualbox/VBoxXPCOMIPCD
shrinking /nix/store/krax6fgrmah9zgzz0bfjn77rdbjl5xjp-virtualbox-5.2.14/libexec/virtualbox/VBoxSharedFolders.so
shrinking RPATHs of ELF executables and libraries in /nix/store/jh1y9grp4hfcbllf947jrvsgrzccaqsh-virtualbox-5.2.14-modsrc
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/jh1y9grp4hfcbllf947jrvsgrzccaqsh-virtualbox-5.2.14-modsrc
/nix/store/jh1y9grp4hfcbllf947jrvsgrzccaqsh-virtualbox-5.2.14-modsrc/build_in_tmp: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/jh1y9grp4hfcbllf947jrvsgrzccaqsh-virtualbox-5.2.14-modsrc...
shrinking RPATHs of ELF executables and libraries in /nix/store/jh1y9grp4hfcbllf947jrvsgrzccaqsh-virtualbox-5.2.14-modsrc
postPatchMkspecs
/nix/store/krax6fgrmah9zgzz0bfjn77rdbjl5xjp-virtualbox-5.2.14
```
