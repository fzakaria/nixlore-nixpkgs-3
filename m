From: "iwanb" <iwanb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox no WebGL on Intel hardware: FEATURE_FAILURE_GLXTEST_FAILED
Date: Tue, 04 May 2021 18:59:54 +0000
Message-ID: <81514.c832171535@nixpkgs.nixlore.dev>
In-Reply-To: <81514@nixpkgs.nixlore.dev>
References: <81514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81514#issuecomment-832171535
X-GitHub-Login: iwanb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[edit] Nevermind, it seems it was using an older version of firefox because it was installed in .nix-profile.

I see the same problem on unstable, with both firefox and firefox-bin.
