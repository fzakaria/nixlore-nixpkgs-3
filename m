From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.dde-network-utils: init at 0.1.2
Date: Mon, 08 Apr 2019 03:33:13 +0000
Message-ID: <59038.r223631736@nixpkgs.nixlore.dev>
In-Reply-To: <59038@nixpkgs.nixlore.dev>
References: <59038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59038#pullrequestreview-223631736
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Rather interesting that we need to set
```
QMAKE_PKGCONFIG_PREFIX = $$PREFIX
```
to get a prefix that's not from qtbase.

Other than that this should be fine.

Reviewed-by: worldofpeace <worldofpeace@users.noreply.github.com>
