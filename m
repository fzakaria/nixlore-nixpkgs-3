From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snd: 18.3 -> 18.4
Date: Tue, 05 Jun 2018 22:41:21 +0000
Message-ID: <41507.c394883352@nixpkgs.nixlore.dev>
In-Reply-To: <41507@nixpkgs.nixlore.dev>
References: <41507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41507#issuecomment-394883352
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41507&attempt_id=ebaf8685-6390-4b65-8ec1-0f11f865c27e)

Attempted: snd

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mjj4w55zxs6frv2k1jwwj6prfvc5khq8-snd-18.4
shrinking /nix/store/mjj4w55zxs6frv2k1jwwj6prfvc5khq8-snd-18.4/bin/snd
gzipping man pages under /nix/store/mjj4w55zxs6frv2k1jwwj6prfvc5khq8-snd-18.4/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mjj4w55zxs6frv2k1jwwj6prfvc5khq8-snd-18.4/bin
patching script interpreter paths in /nix/store/mjj4w55zxs6frv2k1jwwj6prfvc5khq8-snd-18.4
checking for references to /build in /nix/store/mjj4w55zxs6frv2k1jwwj6prfvc5khq8-snd-18.4...
/nix/store/mjj4w55zxs6frv2k1jwwj6prfvc5khq8-snd-18.4
```
