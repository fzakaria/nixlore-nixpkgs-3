From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Overlays
Date: Sat, 03 Jun 2017 10:49:00 +0000
Message-ID: <26321.c305967412@nixpkgs.nixlore.dev>
In-Reply-To: <26321@nixpkgs.nixlore.dev>
References: <26321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26321#issuecomment-305967412
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@qknight I see that you might have got inspiration from https://github.com/mozilla/nixpkgs-mozilla/ repository, but the `default.nix` file is not an overlay yet, and suffer from the same issues mentioned above.  It makes use of overlays, such as the `rust-overlay.nix` file.
