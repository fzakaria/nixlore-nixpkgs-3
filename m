From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nspr: 4.17 -> 4.18
Date: Wed, 28 Feb 2018 07:55:53 +0000
Message-ID: <35926.c369151606@nixpkgs.nixlore.dev>
In-Reply-To: <35926@nixpkgs.nixlore.dev>
References: <35926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35926#issuecomment-369151606
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35926&attempt_id=4e8067f1-3141-4cb8-9604-035007518c2e)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/05zx05armqbmpaddphl551gkkmf152rn-nspr-4.18/lib
patching script interpreter paths in /nix/store/05zx05armqbmpaddphl551gkkmf152rn-nspr-4.18
checking for references to /build in /nix/store/05zx05armqbmpaddphl551gkkmf152rn-nspr-4.18...
shrinking RPATHs of ELF executables and libraries in /nix/store/qb0z4s2g2jh1ldpa831ram8jj6jd8s5v-nspr-4.18-dev
strip is /nix/store/viv0il4zpdqj4p7yamwbmn2k9pb8dcnv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/qb0z4s2g2jh1ldpa831ram8jj6jd8s5v-nspr-4.18-dev/lib  /nix/store/qb0z4s2g2jh1ldpa831ram8jj6jd8s5v-nspr-4.18-dev/bin
patching script interpreter paths in /nix/store/qb0z4s2g2jh1ldpa831ram8jj6jd8s5v-nspr-4.18-dev
/nix/store/qb0z4s2g2jh1ldpa831ram8jj6jd8s5v-nspr-4.18-dev/bin/nspr-config: interpreter directive changed from "/bin/sh" to "/nix/store/xb5jmm0qvf472sa1v2s4aqakfr7lrw33-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/qb0z4s2g2jh1ldpa831ram8jj6jd8s5v-nspr-4.18-dev...
/nix/store/05zx05armqbmpaddphl551gkkmf152rn-nspr-4.18
```
