From: "berquist" <berquist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xpra service: fails to run
Date: Mon, 28 Dec 2026 18:34:30 +0000
Message-ID: <180435.c8160338324@nixpkgs.nixlore.dev>
In-Reply-To: <180435@nixpkgs.nixlore.dev>
References: <180435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180435#issuecomment-8160338324
X-GitHub-Login: berquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed in #594383, check `nix-build --attr nixosTests.xpra`.
