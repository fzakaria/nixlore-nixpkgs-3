From: "sjmackenzie" <sjmackenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Carnix: 0.7.2 -> 0.8.10
Date: Fri, 26 Oct 2018 12:48:32 +0000
Message-ID: <40587.c433396080@nixpkgs.nixlore.dev>
In-Reply-To: <40587@nixpkgs.nixlore.dev>
References: <40587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40587#issuecomment-433396080
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Na mate, I haven't got to the stage to regenerate my Cargo.nix file. It's failing when loading `carnix-0.8.11` into the `nix-shell`. In other words there seems to be a syntax in your most recent patch. Here's the error message https://gist.github.com/GrahamcOfBorg/712adeff95a6d8448d83780b513aa89e
