From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] texlive: 2015 -> 2016
Date: Tue, 21 Jun 2016 10:55:59 +0000
Message-ID: <16391.c227406504@nixpkgs.nixlore.dev>
In-Reply-To: <16391@nixpkgs.nixlore.dev>
References: <16391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16391#issuecomment-227406504
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also got:

```
output path ‘/nix/store/wx77rngg1yx1ixbcv8wwkc5msqld7hm2-xassoccnt.tar.xz’ has sha512 hash ‘15rcb708spq8hv65lvccq1vnv4zbsd088g7ng0cydlyl8f3xmi2kk14244md50yzvq41qyfiizvkp72722592j927xn3ndv54vdqrp4’ when ‘2xbc9yxlzszcxc00n75vfq0xdbnh367s64hwcdq9p3jn3h154s6f5rwky54spzh1pxvfrs2hp2qg9mddsxh8an095ksgmp7845fg1ag’ was expected
```

but after running again `sudo nixos-rebuild switch`, it seems to move on...
