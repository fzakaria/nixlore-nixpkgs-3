From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Support socket activated session dbus
Date: Sun, 01 Dec 2019 13:46:24 +0000
Message-ID: <67942.c560110260@nixpkgs.nixlore.dev>
In-Reply-To: <67942@nixpkgs.nixlore.dev>
References: <67942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67942#issuecomment-560110260
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I've been using this for quite a while on my 19.09 laptops without any issues so I think everything should be good. But I manually inject the `move-systemd-user-units.sh` into the packages I use. I cannot vouch for everything working when all packages are given this hook through stdenv.
