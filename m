From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adoptopenjdk-icedtea-web: rename from icedtea_web
Date: Wed, 21 Aug 2019 19:40:16 +0000
Message-ID: <67214.c523618407@nixpkgs.nixlore.dev>
In-Reply-To: <67214@nixpkgs.nixlore.dev>
References: <67214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67214#issuecomment-523618407
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to rename the references within nixpkgs as well.

This was the only one
```
pkgs/applications/networking/browsers/firefox/wrapper.nix
6:, jrePlugin, icedtea_web
58:          ++ lib.optional icedtea icedtea_web
```

Also, I think a more descriptive commit msg would be 
```
adoptopenjdk-icedtea-web: rename from icedtea_web
```
