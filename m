From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.uproot: init at 2.8.23.
Date: Thu, 19 Apr 2018 07:56:44 +0000
Message-ID: <39120.c382645294@nixpkgs.nixlore.dev>
In-Reply-To: <39120@nixpkgs.nixlore.dev>
References: <39120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39120#issuecomment-382645294
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39120&attempt_id=4f981914-b966-40f3-ada0-225d38204679)

Attempted: python3.pkgs.uproot

Partial log (click to expand)
```
Installing collected packages: uproot
Successfully installed uproot-2.8.16
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nq9lpyzs5zzg5hy3i60v20xsn60mhr6z-python3.6-uproot-2.8.16
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nq9lpyzs5zzg5hy3i60v20xsn60mhr6z-python3.6-uproot-2.8.16/lib
patching script interpreter paths in /nix/store/nq9lpyzs5zzg5hy3i60v20xsn60mhr6z-python3.6-uproot-2.8.16
checking for references to /build in /nix/store/nq9lpyzs5zzg5hy3i60v20xsn60mhr6z-python3.6-uproot-2.8.16...
/nix/store/nq9lpyzs5zzg5hy3i60v20xsn60mhr6z-python3.6-uproot-2.8.16
```
