From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go 1.12 -> 1.13
Date: Wed, 04 Sep 2019 12:49:47 +0000
Message-ID: <68101.c527885705@nixpkgs.nixlore.dev>
In-Reply-To: <68101@nixpkgs.nixlore.dev>
References: <68101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68101#issuecomment-527885705
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please also set `buildGoPackage = buildGo113Package;` in `all-packages.nix`
