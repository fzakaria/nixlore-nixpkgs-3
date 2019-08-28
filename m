From: "dawidsowa" <dawidsowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ariang: init at 1.1.3
Date: Wed, 28 Aug 2019 21:06:50 +0000
Message-ID: <67616.c525922837@nixpkgs.nixlore.dev>
In-Reply-To: <67616@nixpkgs.nixlore.dev>
References: <67616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67616#issuecomment-525922837
X-GitHub-Login: dawidsowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> how is this supposed to be used? just curious. I'm also not familiar with using js frameworks through nix.

I use it like this:
``` nix
      services.nginx.virtualHosts."aria2.${domain}" = {
        root = "${pkgs.ariang}";
      };
```
