From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igv: 2.4.13 -> 2.4.14
Date: Fri, 17 Aug 2018 08:35:42 +0000
Message-ID: <45217.c413797397@nixpkgs.nixlore.dev>
In-Reply-To: <45217@nixpkgs.nixlore.dev>
References: <45217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45217#issuecomment-413797397
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45217&attempt_id=2787ef1e-8033-47e7-8228-014bb9613ad3)

Attempted: igv

Partial log (click to expand)
```
'readme.txt' -> '/nix/store/4wvhmxia7xv6dgs1zslfdi4carpms9z4-igv-2.4.14/share/readme.txt'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4wvhmxia7xv6dgs1zslfdi4carpms9z4-igv-2.4.14
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4wvhmxia7xv6dgs1zslfdi4carpms9z4-igv-2.4.14/bin
patching script interpreter paths in /nix/store/4wvhmxia7xv6dgs1zslfdi4carpms9z4-igv-2.4.14
/nix/store/4wvhmxia7xv6dgs1zslfdi4carpms9z4-igv-2.4.14/share/igv.sh: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
/nix/store/4wvhmxia7xv6dgs1zslfdi4carpms9z4-igv-2.4.14/share/igv.command: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/4wvhmxia7xv6dgs1zslfdi4carpms9z4-igv-2.4.14...
/nix/store/4wvhmxia7xv6dgs1zslfdi4carpms9z4-igv-2.4.14
```
