From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chirp: 20180325 -> 20180412
Date: Fri, 20 Apr 2018 18:27:28 +0000
Message-ID: <39271.c383182920@nixpkgs.nixlore.dev>
In-Reply-To: <39271@nixpkgs.nixlore.dev>
References: <39271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39271#issuecomment-383182920
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39271&attempt_id=a5b6043d-cd11-45bf-9491-1d8ce1cbafb7)

Attempted: chirp

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0y0scqrpwqy6jr6fpv1v3pnxsvlijr2w-chirp-daily-20180412
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0y0scqrpwqy6jr6fpv1v3pnxsvlijr2w-chirp-daily-20180412/bin
patching script interpreter paths in /nix/store/0y0scqrpwqy6jr6fpv1v3pnxsvlijr2w-chirp-daily-20180412
/nix/store/0y0scqrpwqy6jr6fpv1v3pnxsvlijr2w-chirp-daily-20180412/share/chirp/rpttool: interpreter directive changed from "/usr/bin/env python" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python"
/nix/store/0y0scqrpwqy6jr6fpv1v3pnxsvlijr2w-chirp-daily-20180412/share/chirp/chirpw: interpreter directive changed from "/usr/bin/env python" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python"
checking for references to /build in /nix/store/0y0scqrpwqy6jr6fpv1v3pnxsvlijr2w-chirp-daily-20180412...
/nix/store/0y0scqrpwqy6jr6fpv1v3pnxsvlijr2w-chirp-daily-20180412
```
