From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron-cash: 2.9.4 -> 3.0
Date: Wed, 13 Dec 2017 23:32:44 +0000
Message-ID: <32642.c351559387@nixpkgs.nixlore.dev>
In-Reply-To: <32642@nixpkgs.nixlore.dev>
References: <32642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32642#issuecomment-351559387
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I too am interested in how to properly setup the QT plugin path. The electrum package just crashes unless `QT_PLUGIN_*` is set appropriately. The expressions should be harmonized, I think or even unified if possible.
