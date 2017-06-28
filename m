From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot install rustBeta.rustc
Date: Wed, 28 Jun 2017 14:42:17 +0000
Message-ID: <26925.c311681127@nixpkgs.nixlore.dev>
In-Reply-To: <26925@nixpkgs.nixlore.dev>
References: <26925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26925#issuecomment-311681127
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately this is broken at the moment: http://hydra.nixos.org/build/55220062
As a temporary workaround there is also `rustNightlyBin`, which fetches rust builds from Mozilla.
There is also: https://github.com/mozilla/nixpkgs-mozilla
