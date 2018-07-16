From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell/network: 2.6.3.4 -> 2.6.3.6 (release-18.03)
Date: Mon, 16 Jul 2018 07:44:26 +0000
Message-ID: <43549.r137323085@nixpkgs.nixlore.dev>
In-Reply-To: <43549@nixpkgs.nixlore.dev>
References: <43549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43549#pullrequestreview-137323085
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I believe in this particular case it's fine (and actually preferable) to edit the `hackage-packages.nix` file directly. If we ever update the package set in the release branch, then we'll end up with that version anyway and an override does need to be removed in such a case.

Reviewed-by: peti <peti@users.noreply.github.com>
