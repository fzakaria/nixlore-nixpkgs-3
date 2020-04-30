From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lutris: add gtk3 and glib setup hooks
Date: Thu, 30 Apr 2020 17:54:45 +0000
Message-ID: <86281.c622007971@nixpkgs.nixlore.dev>
In-Reply-To: <86281@nixpkgs.nixlore.dev>
References: <86281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86281#issuecomment-622007971
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't build your branch:
```
building '/nix/store/1wd8xs3q1qipgb95gwqhhmdl53gk53rr-steamrt-legacy.deb.drv'...
building '/nix/store/fwy2hv5i9rri6ymv905cq84np32afyx8-vulkan-utils-multiarch.deb.drv'...
collision between `/nix/store/9m35bak59zy72kkyq4h89y6h39ighl3s-gtk+3-3.24.17/bin/gtk-update-icon-cache' and `/nix/store/z48f0dyzv4a6cbsf2nkpzk42rp93s23s-gtk+-2.24.32/bin/gtk-update-icon-cache'

trying http://repo.steampowered.com/steamrt/pool/main/s/steam-runtime-tools/steam-runtime-tools-bin_0.20200109.0-0+steamrt1.1+srt1_amd64.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
building '/nix/store/1ga77sxq9ppss4x56ngxs1qbsqn8agrs-waffle-utils.deb.drv'...

trying http://repo.steampowered.com/steamrt/pool/main/s/steamrt/steamrt-legacy_1.20200128.0+srt1_amd64.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found

trying https://public.abbradar.moe/steamrt/pool/main/s/steam-runtime-tools/steam-runtime-tools-bin_0.20200109.0-0+steamrt1.1+srt1_amd64.deb
```

Sorry, I don't have time to debug this at the moment :disappointed:
