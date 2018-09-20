From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opusfile: 0.10 -> 0.11
Date: Thu, 20 Sep 2018 13:59:27 +0000
Message-ID: <46981.c423193886@nixpkgs.nixlore.dev>
In-Reply-To: <46981@nixpkgs.nixlore.dev>
References: <46981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46981#issuecomment-423193886
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46981&attempt_id=bdd009a3-e029-44ce-bec8-91a90367dd2b)

Attempted: opusfile

Partial log (click to expand)
```
 /nix/store/zkfqg7icazgz0kj7rff6zdfbcf3v79sa-coreutils-8.29/bin/mkdir -p '/nix/store/6gyzkxknqdfffdhr9j6dl7h9y6xx125c-opusfile-0.11/include/opus'
 /nix/store/zkfqg7icazgz0kj7rff6zdfbcf3v79sa-coreutils-8.29/bin/install -c -m 644 include/opusfile.h '/nix/store/6gyzkxknqdfffdhr9j6dl7h9y6xx125c-opusfile-0.11/include/opus'
 /nix/store/zkfqg7icazgz0kj7rff6zdfbcf3v79sa-coreutils-8.29/bin/mkdir -p '/nix/store/6gyzkxknqdfffdhr9j6dl7h9y6xx125c-opusfile-0.11/lib/pkgconfig'
 /nix/store/zkfqg7icazgz0kj7rff6zdfbcf3v79sa-coreutils-8.29/bin/install -c -m 644 opusfile.pc opusurl.pc '/nix/store/6gyzkxknqdfffdhr9j6dl7h9y6xx125c-opusfile-0.11/lib/pkgconfig'
make[1]: Leaving directory '/private/tmp/nix-build-opusfile-0.11.drv-0/opusfile-0.11'
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/6gyzkxknqdfffdhr9j6dl7h9y6xx125c-opusfile-0.11/lib
patching script interpreter paths in /nix/store/6gyzkxknqdfffdhr9j6dl7h9y6xx125c-opusfile-0.11
/nix/store/6gyzkxknqdfffdhr9j6dl7h9y6xx125c-opusfile-0.11
```
