From: "tftio" <tftio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] window-manager service: add notion
Date: Tue, 14 Jul 2015 17:14:48 +0000
Message-ID: <8815.c121312076@nixpkgs.nixlore.dev>
In-Reply-To: <8815@nixpkgs.nixlore.dev>
References: <8815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8815#issuecomment-121312076
X-GitHub-Login: tftio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to add the following to my configuration:

``` nix
  services.xserver.windowManager = {
    notion.enable = true;
    default = "notion";
  };
```

... and notion starts up as expected.
