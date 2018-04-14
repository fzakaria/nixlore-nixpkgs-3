From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] extundelete: fix build with e2fsprogs 1.44
Date: Sat, 14 Apr 2018 23:57:58 +0000
Message-ID: <38954.c381369150@nixpkgs.nixlore.dev>
In-Reply-To: <38954@nixpkgs.nixlore.dev>
References: <38954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38954#issuecomment-381369150
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38954&attempt_id=daab83ad-33f6-46ab-a0e7-57941fad0f18)

Attempted: extundelete

Partial log (click to expand)
```
Making install in src
  /nix/store/0svz5all13h1lxkfbx5y9vvy6r4cy422-coreutils-8.29/bin/install -c extundelete '/nix/store/2ndznqrvr1crlhz16pc14p8nigab1fq8-extundelete-0.2.4/bin'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2ndznqrvr1crlhz16pc14p8nigab1fq8-extundelete-0.2.4
shrinking /nix/store/2ndznqrvr1crlhz16pc14p8nigab1fq8-extundelete-0.2.4/bin/extundelete
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2ndznqrvr1crlhz16pc14p8nigab1fq8-extundelete-0.2.4/bin
patching script interpreter paths in /nix/store/2ndznqrvr1crlhz16pc14p8nigab1fq8-extundelete-0.2.4
checking for references to /build in /nix/store/2ndznqrvr1crlhz16pc14p8nigab1fq8-extundelete-0.2.4...
/nix/store/2ndznqrvr1crlhz16pc14p8nigab1fq8-extundelete-0.2.4
```
