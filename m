From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler: 0.63.0 -> 0.64.0
Date: Mon, 30 Apr 2018 22:07:35 +0000
Message-ID: <39742.c385543389@nixpkgs.nixlore.dev>
In-Reply-To: <39742@nixpkgs.nixlore.dev>
References: <39742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39742#issuecomment-385543389
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39742&attempt_id=1ace4bc7-b404-4562-978f-c6ec646a440c)

Attempted: poppler_utils

Partial log (click to expand)
```
strip is /nix/store/zfaw1lpb8v14qkay8yw82xkwxvpd6v5x-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v3rligzxz2rqd6yh88rg1xfn2qzi3xmc-poppler-utils-0.64.0/lib  /nix/store/v3rligzxz2rqd6yh88rg1xfn2qzi3xmc-poppler-utils-0.64.0/bin
patching script interpreter paths in /nix/store/v3rligzxz2rqd6yh88rg1xfn2qzi3xmc-poppler-utils-0.64.0
checking for references to /build in /nix/store/v3rligzxz2rqd6yh88rg1xfn2qzi3xmc-poppler-utils-0.64.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/98jjlch0zpmhg3ykyk5rfy2rrmm45nwf-poppler-utils-0.64.0-dev
strip is /nix/store/zfaw1lpb8v14qkay8yw82xkwxvpd6v5x-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/98jjlch0zpmhg3ykyk5rfy2rrmm45nwf-poppler-utils-0.64.0-dev/lib
patching script interpreter paths in /nix/store/98jjlch0zpmhg3ykyk5rfy2rrmm45nwf-poppler-utils-0.64.0-dev
checking for references to /build in /nix/store/98jjlch0zpmhg3ykyk5rfy2rrmm45nwf-poppler-utils-0.64.0-dev...
/nix/store/v3rligzxz2rqd6yh88rg1xfn2qzi3xmc-poppler-utils-0.64.0
```
