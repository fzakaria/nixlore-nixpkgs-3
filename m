From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdeDerivation / kdeApp should be documented in the manual
Date: Sun, 28 May 2023 18:30:23 +0000
Message-ID: <19793.c1566223694@nixpkgs.nixlore.dev>
In-Reply-To: <19793@nixpkgs.nixlore.dev>
References: <19793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19793#issuecomment-1566223694
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing since looks like the identifiers `kdeDerivation` and `kdeApp` were separately removed from nixpkgs and replaced with `mkDerivation`:

- `kdeDerivation` was removed and replaced with `mkDerivation` in 7b6f8dc77f7ba2cc28bdff390f5922befefa8b48. 
- `kdeApp` was replaced with `mkDerivation` in 6beea32ab104af7aad43383513682198d2f01430

I'm a little less sure given the ubiquity of the name `mkDerivation` whether this ever got sufficiently documented, but the renames probably merit taking it up in a fresh issue?
