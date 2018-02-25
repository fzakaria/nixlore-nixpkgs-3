From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcftools: 1.6 -> 1.7
Date: Sun, 25 Feb 2018 17:07:23 +0000
Message-ID: <35555.c368325807@nixpkgs.nixlore.dev>
In-Reply-To: <35555@nixpkgs.nixlore.dev>
References: <35555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35555#issuecomment-368325807
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35555&attempt_id=24c2e8ea-e4d3-4e42-b299-b6d454b9d1ee)

Partial log (click to expand)
```
shrinking /nix/store/5yasri83ahcvhx06dv92fpzmxay9c833-bcftools-1.7/libexec/bcftools/tag2tag.so
shrinking /nix/store/5yasri83ahcvhx06dv92fpzmxay9c833-bcftools-1.7/libexec/bcftools/split.so
shrinking /nix/store/5yasri83ahcvhx06dv92fpzmxay9c833-bcftools-1.7/libexec/bcftools/impute-info.so
shrinking /nix/store/5yasri83ahcvhx06dv92fpzmxay9c833-bcftools-1.7/libexec/bcftools/mendelian.so
shrinking /nix/store/5yasri83ahcvhx06dv92fpzmxay9c833-bcftools-1.7/bin/bcftools
gzipping man pages under /nix/store/5yasri83ahcvhx06dv92fpzmxay9c833-bcftools-1.7/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5yasri83ahcvhx06dv92fpzmxay9c833-bcftools-1.7/libexec  /nix/store/5yasri83ahcvhx06dv92fpzmxay9c833-bcftools-1.7/bin 
patching script interpreter paths in /nix/store/5yasri83ahcvhx06dv92fpzmxay9c833-bcftools-1.7
checking for references to /tmp/nix-build-bcftools-1.7.drv-0 in /nix/store/5yasri83ahcvhx06dv92fpzmxay9c833-bcftools-1.7...
```
