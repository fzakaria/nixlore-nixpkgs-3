From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add postgis 2.4.0
Date: Wed, 11 Oct 2017 16:47:56 +0000
Message-ID: <30321.c335873670@nixpkgs.nixlore.dev>
In-Reply-To: <30321@nixpkgs.nixlore.dev>
References: <30321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30321#issuecomment-335873670
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* The test is not defined anyway. You would have to add it to `nixos/release.nix` and then run `nix-build -A tests.postgis.x86_64-linux nixos/release.nix  --show-trace`.

* If you are not using some code, you can just delete it instead of commenting.
