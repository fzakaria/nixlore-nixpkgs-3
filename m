From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre-web: dont test Python Metadata
Date: Sun, 27 Dec 2026 08:06:56 +0000
Message-ID: <607291.c8115504466@nixpkgs.nixlore.dev>
In-Reply-To: <607291@nixpkgs.nixlore.dev>
References: <607291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607291#issuecomment-8115504466
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the actual package name?

`calibreweb` (https://github.com/janeczku/calibre-web/blob/c9b2e581bca0dc0825241fdfc46221fd941d9d35/pyproject.toml#L6)

(Yes we could change the pname, the module and the tests, but since this is a leaflet package and no other package depends on it, I guess we can keep the name as `calibre-web`)
