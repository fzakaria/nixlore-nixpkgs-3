From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains-jdk
Date: Thu, 21 Sep 2017 11:08:48 +0000
Message-ID: <29634.c331125601@nixpkgs.nixlore.dev>
In-Reply-To: <29634@nixpkgs.nixlore.dev>
References: <29634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29634#issuecomment-331125601
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks webstorm needs an update:

```
curl: (22) The requested URL returned error: 403 Forbidden
error: cannot download WebStorm-2017.2.2.tar.gz from any mirror
builder for ‘/nix/store/fbm001gyakixdfyk4dy4aifip065d064-WebStorm-2017.2.2.tar.gz.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/9x2wg6ixypg8308m8wg5vv53mw60kj9v-webstorm-2017.2.2.drv’: 1 dependencies couldn't be built
```
