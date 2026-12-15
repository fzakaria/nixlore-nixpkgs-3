From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limusic: init at 1.5.0
Date: Tue, 15 Dec 2026 21:18:16 +0000
Message-ID: <602861.r6360303767@nixpkgs.nixlore.dev>
In-Reply-To: <602861@nixpkgs.nixlore.dev>
References: <602861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602861#pullrequestreview-6360303767
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please walk me through this. Why exactly you're fetching two rust crates through `fetchurl` and inject them through the nix package declaration? Shouldn't the `Cargo.toml` handle that?
