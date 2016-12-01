From: "mrobbetts" <mrobbetts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ntp-4.2.8p9 fails to build against libressl
Date: Thu, 01 Dec 2016 22:51:55 +0000
Message-ID: <20843.c264320529@nixpkgs.nixlore.dev>
In-Reply-To: <20843@nixpkgs.nixlore.dev>
References: <20843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20843#issuecomment-264320529
X-GitHub-Login: mrobbetts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, that isn't right. I'm following master -- I override `nix.nixPath` in my `configuration.nix` with a local clone of the repo (I know I know, following master breaks now and then... like now, possibly). I take it that` nix-instantiate` doesn't notice!

Anyway, I normally wait out breakages like this and they normally get fixed in a few days. But it has been long enough now that it seemed worth reporting.
