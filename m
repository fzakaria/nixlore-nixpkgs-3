From: "adamse" <adamse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: use ld.gold on linux for GHC 8.8.3
Date: Sat, 29 Feb 2020 08:50:09 +0000
Message-ID: <81357.c592921380@nixpkgs.nixlore.dev>
In-Reply-To: <81357@nixpkgs.nixlore.dev>
References: <81357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81357#issuecomment-592921380
X-GitHub-Login: adamse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the same change as in https://github.com/NixOS/nixpkgs/pull/80466 ported to the just released 8.8.3.

Would some refactoring of the ghc derivations to share more of this configuration code be welcome?
