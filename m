From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chirp: 20180606 -> 20180611
Date: Thu, 14 Jun 2018 21:02:49 +0000
Message-ID: <42039.c397437353@nixpkgs.nixlore.dev>
In-Reply-To: <42039@nixpkgs.nixlore.dev>
References: <42039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42039#issuecomment-397437353
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42039&attempt_id=76b66a63-d220-4673-88c6-ceace938dd43)

Attempted: chirp

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/b4iyklh8y10knkzrrw45dsz95hvs38mr-chirp-daily-20180611
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b4iyklh8y10knkzrrw45dsz95hvs38mr-chirp-daily-20180611/bin
patching script interpreter paths in /nix/store/b4iyklh8y10knkzrrw45dsz95hvs38mr-chirp-daily-20180611
/nix/store/b4iyklh8y10knkzrrw45dsz95hvs38mr-chirp-daily-20180611/share/chirp/rpttool: interpreter directive changed from "/usr/bin/env python" to "/nix/store/6zmk1ankwbnydn447vnv8m3rqx8yjm6l-python-2.7.15/bin/python"
/nix/store/b4iyklh8y10knkzrrw45dsz95hvs38mr-chirp-daily-20180611/share/chirp/chirpw: interpreter directive changed from "/usr/bin/env python" to "/nix/store/6zmk1ankwbnydn447vnv8m3rqx8yjm6l-python-2.7.15/bin/python"
checking for references to /build in /nix/store/b4iyklh8y10knkzrrw45dsz95hvs38mr-chirp-daily-20180611...
/nix/store/b4iyklh8y10knkzrrw45dsz95hvs38mr-chirp-daily-20180611
```
