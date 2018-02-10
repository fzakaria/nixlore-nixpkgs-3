From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Dlang update
Date: Sat, 10 Feb 2018 16:44:14 +0000
Message-ID: <34812.c364670136@nixpkgs.nixlore.dev>
In-Reply-To: <34812@nixpkgs.nixlore.dev>
References: <34812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34812#issuecomment-364670136
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34812&attempt_id=012e2c48-3f4b-403a-aac6-f08381d75a8a)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/llb71z6xg234n0yih1m91mg194xvf5gd-dubUnittests-1.7.2
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/llb71z6xg234n0yih1m91mg194xvf5gd-dubUnittests-1.7.2
checking for references to /tmp/nix-build-dubUnittests-1.7.2.drv-0 in /nix/store/llb71z6xg234n0yih1m91mg194xvf5gd-dubUnittests-1.7.2...
building path(s) ‘/nix/store/5ssn35s30fjdqj1wipnl39q893mp04k2-dub-1.7.2’
installing
/nix/store/qcydsjd0l6g8308pqsksabsnv0dmyl1d-dmd-2.078.2
/nix/store/fl7f2cp7mlrp99injv7agbmg170kb04z-dtools-2.078.2
/nix/store/5ssn35s30fjdqj1wipnl39q893mp04k2-dub-1.7.2
```
