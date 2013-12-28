From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] network-manager-applet: re-do schema generation
Date: Sat, 28 Dec 2013 21:45:33 +0000
Message-ID: <1391.c31305639@nixpkgs.nixlore.dev>
In-Reply-To: <1391@nixpkgs.nixlore.dev>
References: <1391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1391#issuecomment-31305639
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently using

```
   (pkgs.lib.overrideDerivation pkgs.networkmanagerapplet (attrs: {
      preFixup = "";
    }))
```
