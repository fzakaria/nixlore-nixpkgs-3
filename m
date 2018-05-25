From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abcm2ps: 8.13.21 -> 8.13.22
Date: Fri, 25 May 2018 02:08:41 +0000
Message-ID: <41066.c391919867@nixpkgs.nixlore.dev>
In-Reply-To: <41066@nixpkgs.nixlore.dev>
References: <41066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41066#issuecomment-391919867
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41066&attempt_id=bff0b027-b31f-4f18-8528-f04f4e9dd43e)

Attempted: abcm2ps

Partial log (click to expand)
```
for f in ./*.abc ./*.eps ./*.txt; do \
        install -m 644 $f /nix/store/dblzxz20pywg3ch032x315kbfcgy5vvj-abcm2ps-8.13.22/doc/abcm2ps; \
done
glibPreFixupPhase
post-installation fixup
moving /nix/store/dblzxz20pywg3ch032x315kbfcgy5vvj-abcm2ps-8.13.22/doc to /nix/store/dblzxz20pywg3ch032x315kbfcgy5vvj-abcm2ps-8.13.22/share/doc
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/dblzxz20pywg3ch032x315kbfcgy5vvj-abcm2ps-8.13.22/bin
patching script interpreter paths in /nix/store/dblzxz20pywg3ch032x315kbfcgy5vvj-abcm2ps-8.13.22
/nix/store/dblzxz20pywg3ch032x315kbfcgy5vvj-abcm2ps-8.13.22
```
