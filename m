From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustPackage: allow patches to fix Cargo.lock
Date: Tue, 14 Aug 2018 02:20:54 +0000
Message-ID: <44981.c412731492@nixpkgs.nixlore.dev>
In-Reply-To: <44981@nixpkgs.nixlore.dev>
References: <44981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44981#issuecomment-412731492
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 I don't know how to verify with `--check` for the cargo dependencies. However, I did test by changing one character from `cargoSha256`, and check the error'd output hash was actually the previous hash.

@symphorien Good point, done!
