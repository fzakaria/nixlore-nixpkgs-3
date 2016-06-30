From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: json-glib-1.2.0 not installing on Darwin
Date: Thu, 30 Jun 2016 14:26:52 +0000
Message-ID: <16615.c229674661@nixpkgs.nixlore.dev>
In-Reply-To: <16615@nixpkgs.nixlore.dev>
References: <16615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16615#issuecomment-229674661
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you see if this works?

``` sh
nix-env -f https://github.com/NixOS/nixpkgs/archive/994c845405c7f2cae01a89125b8781f66e6b83fa.tar.gz -i json-glib-1.2.0
```
