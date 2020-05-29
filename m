From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Activation script snippet "nix" failed
Date: Fri, 29 May 2020 21:09:04 +0000
Message-ID: <72372.c636193215@nixpkgs.nixlore.dev>
In-Reply-To: <72372@nixpkgs.nixlore.dev>
References: <72372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72372#issuecomment-636193215
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just submitted https://github.com/NixOS/nixpkgs/pull/89191 which hopefully backports the relevant fixes from #87182, so as to fix this on 20.03 without breaking backwards-compatibility on the API of nixos-install.

Feel free to test and confirm this works as intended! Reopening as missing backport for the time being :)
