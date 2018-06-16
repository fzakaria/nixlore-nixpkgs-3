From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: selenium server cant start crome using its driver
Date: Sat, 16 Jun 2018 18:05:16 +0000
Message-ID: <15316.c397829478@nixpkgs.nixlore.dev>
In-Reply-To: <15316@nixpkgs.nixlore.dev>
References: <15316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15316#issuecomment-397829478
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 the actual full issue is that the selenoium server hub is not able to function when a different system (like a fedora) requests a remote browser from it, so locally isnt relevant for the full issue

i'll probably retry in a few week, i currently dont run nix
