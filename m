From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.10.0 -> 2.10.1
Date: Wed, 05 Oct 2016 18:21:09 +0000
Message-ID: <19248.c251756551@nixpkgs.nixlore.dev>
In-Reply-To: <19248@nixpkgs.nixlore.dev>
References: <19248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19248#issuecomment-251756551
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

strange, I thought I have also sandbox enabled:

``` nix
# /etc/nixos/configuration.nix

nix = {
  extraOptions = ''
    build-use-sandbox = true
  ''
}
```
