From: "weriomat" <weriomat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: borgmatic service cannot import apprise
Date: Mon, 21 Dec 2026 17:21:42 +0000
Message-ID: <345476.c7920536802@nixpkgs.nixlore.dev>
In-Reply-To: <345476@nixpkgs.nixlore.dev>
References: <345476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345476#issuecomment-7920536802
X-GitHub-Login: weriomat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chrichrichri is this still a problem? (as I am wondering if this issue should be open still)

Looking at the [package](https://github.com/NixOS/nixpkgs/blob/nixos-26.11/pkgs/by-name/bo/borgmatic/package.nix#L67) the apprise python3Package should now be included in the package by default...
