From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uwsgi: 2.0.16 -> 2.0.17
Date: Fri, 09 Mar 2018 23:44:25 +0000
Message-ID: <36708.c371977072@nixpkgs.nixlore.dev>
In-Reply-To: <36708@nixpkgs.nixlore.dev>
References: <36708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36708#issuecomment-371977072
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36708&attempt_id=7dbcc2ed-e2c8-46df-9ff5-587b5796afc7)

Partial log (click to expand)
```
total build time: 9 seconds
*** uWSGI is ready, launch it with ./uwsgi ***
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/22q44dlwa34xal0mggf9vqy1clsvad65-uwsgi-2.0.17
shrinking /nix/store/22q44dlwa34xal0mggf9vqy1clsvad65-uwsgi-2.0.17/bin/uwsgi
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/22q44dlwa34xal0mggf9vqy1clsvad65-uwsgi-2.0.17/lib  /nix/store/22q44dlwa34xal0mggf9vqy1clsvad65-uwsgi-2.0.17/bin 
patching script interpreter paths in /nix/store/22q44dlwa34xal0mggf9vqy1clsvad65-uwsgi-2.0.17
checking for references to /tmp/nix-build-uwsgi-2.0.17.drv-0 in /nix/store/22q44dlwa34xal0mggf9vqy1clsvad65-uwsgi-2.0.17...
```
