From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfce is missing icons
Date: Sat, 23 Mar 2013 15:17:05 +0000
Message-ID: <402.c15338618@nixpkgs.nixlore.dev>
In-Reply-To: <402@nixpkgs.nixlore.dev>
References: <402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402#issuecomment-15338618
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have xfce relevant configuration.nix:

```
  services.xserver.desktopManager.default = "xfce";
  services.xserver.desktopManager.xfce.enable = true;
```

That's it. Around stdenv-updates branch merge icons disappeared.
