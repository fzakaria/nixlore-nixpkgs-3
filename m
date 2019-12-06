From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Confusing error during upgrade from 18.09 to 19.09
Date: Fri, 06 Dec 2019 14:51:44 +0000
Message-ID: <73221.c562600983@nixpkgs.nixlore.dev>
In-Reply-To: <73221@nixpkgs.nixlore.dev>
References: <73221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73221#issuecomment-562600983
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You simply pass the path to the git clone while doing the `rebuild-switch`

```
sudo nixos-rebuild switch -I nixpkgs=/path/to/nixpkgs/checkout
```
