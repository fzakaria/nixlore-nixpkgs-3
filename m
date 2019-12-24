From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: thunderbird: It's branded as thunderbird daily, although it's a release version
Date: Tue, 24 Dec 2019 06:29:31 +0000
Message-ID: <75904.c568668638@nixpkgs.nixlore.dev>
In-Reply-To: <75904@nixpkgs.nixlore.dev>
References: <75904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75904#issuecomment-568668638
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also even with 
```nix
    thunderbird = pkgs.thunderbird.override {
      enableOfficialBranding = true;
    };
```

it seems to appear as daily and not release. Possibly the flags need to be adjusted?
