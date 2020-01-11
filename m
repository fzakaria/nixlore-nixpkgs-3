From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build wineWow by default
Date: Sat, 11 Jan 2020 03:52:16 +0000
Message-ID: <32435.c573277795@nixpkgs.nixlore.dev>
In-Reply-To: <32435@nixpkgs.nixlore.dev>
References: <32435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32435#issuecomment-573277795
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated the wiki, writing:

```
    # support both 32- and 64-bit applications
    wineWowPackages.stable

    # support 32-bit only
    # wine

    # support 64-bit only
    # (wine.override { wineBuild = "wine64"; })

    # wine-staging (version with experimental features)
    # wineWowPackages.staging
```

Please let me know if there are remaining mistakes in it.
