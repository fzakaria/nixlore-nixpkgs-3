From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doitlive: use python3Packages
Date: Fri, 03 Aug 2018 14:09:34 +0000
Message-ID: <44402.c410265399@nixpkgs.nixlore.dev>
In-Reply-To: <44402@nixpkgs.nixlore.dev>
References: <44402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44402#issuecomment-410265399
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44402&attempt_id=dfcfdbce-ae12-4293-a1e9-ba4e3ec7b5b9)

Attempted: doitlive

Partial log (click to expand)
```
Successfully installed doitlive-3.0.3
/build/doitlive-3.0.3
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/y6cpz9dhfr64xk49qklb88r7v90sdn43-doitlive-3.0.3
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y6cpz9dhfr64xk49qklb88r7v90sdn43-doitlive-3.0.3/lib  /nix/store/y6cpz9dhfr64xk49qklb88r7v90sdn43-doitlive-3.0.3/bin
patching script interpreter paths in /nix/store/y6cpz9dhfr64xk49qklb88r7v90sdn43-doitlive-3.0.3
checking for references to /build in /nix/store/y6cpz9dhfr64xk49qklb88r7v90sdn43-doitlive-3.0.3...
wrapping `/nix/store/y6cpz9dhfr64xk49qklb88r7v90sdn43-doitlive-3.0.3/bin/doitlive'...
/nix/store/y6cpz9dhfr64xk49qklb88r7v90sdn43-doitlive-3.0.3
```
