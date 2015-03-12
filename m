From: "nmikhailov" <nmikhailov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: linux file capabilities
Date: Thu, 12 Mar 2015 13:55:58 +0000
Message-ID: <6768.c78483491@nixpkgs.nixlore.dev>
In-Reply-To: <6768@nixpkgs.nixlore.dev>
References: <6768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6768#issuecomment-78483491
X-GitHub-Login: nmikhailov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman Do you mean without setuidWrapper thing? Because setuidWrapper doesn't copy binary, it copies special program that execv's it.
Well, copying binary should work i guess... Now I wonder why setuidWrapper doesn't do that?  And it seems less agile in terms of having multiple versions of same package and other neat nix features.
