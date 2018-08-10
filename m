From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: thespian: 3.9.2 -> 3.9.4
Date: Fri, 10 Aug 2018 06:30:40 +0000
Message-ID: <44857.c411988737@nixpkgs.nixlore.dev>
In-Reply-To: <44857@nixpkgs.nixlore.dev>
References: <44857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44857#issuecomment-411988737
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44857&attempt_id=36893665-e9fd-40e9-9b2d-2de1c845d98f)

Attempted: pythonPackages.thespian, python3Packages.thespian

Partial log (click to expand)
```
Successfully installed thespian-3.9.4
/build/thespian-3.9.4
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0w9wnxcwh3v5jjvwcnq6b9zyvb5y7rmj-python3.6-thespian-3.9.4
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0w9wnxcwh3v5jjvwcnq6b9zyvb5y7rmj-python3.6-thespian-3.9.4/lib
patching script interpreter paths in /nix/store/0w9wnxcwh3v5jjvwcnq6b9zyvb5y7rmj-python3.6-thespian-3.9.4
checking for references to /build in /nix/store/0w9wnxcwh3v5jjvwcnq6b9zyvb5y7rmj-python3.6-thespian-3.9.4...
/nix/store/9rp2dj8vz49zg9kl9r7q5y9qsv8x1mm9-python2.7-thespian-3.9.4
/nix/store/0w9wnxcwh3v5jjvwcnq6b9zyvb5y7rmj-python3.6-thespian-3.9.4
```
