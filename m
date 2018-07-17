From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC fails because argument list created by nix is too long
Date: Tue, 17 Jul 2018 22:34:00 +0000
Message-ID: <41340.c405750009@nixpkgs.nixlore.dev>
In-Reply-To: <41340@nixpkgs.nixlore.dev>
References: <41340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41340#issuecomment-405750009
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@i-am-the-slime Wait, you're seeing this issue with `stack` already, without nix? On what platform are you?

You will have to build stack from source with the cabal dependency pointed at a commit that includes my patch. I can help you do so if that really is what you need.
