From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: Return a dummy derivation on unsupported platforms
Date: Sat, 06 Jun 2020 10:25:44 +0000
Message-ID: <88727.c640032087@nixpkgs.nixlore.dev>
In-Reply-To: <88727@nixpkgs.nixlore.dev>
References: <88727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88727#issuecomment-640032087
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adisbladis any further comments? I really think the way it currently is done is consistent with the rest of nixpkgs, and if we want a better error message, this should be a nixpkgs-wide (or nix-wide) improvement.
