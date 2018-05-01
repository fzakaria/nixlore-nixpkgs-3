From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xmonad --recompile is broken
Date: Tue, 01 May 2018 20:13:20 +0000
Message-ID: <35445.c385776233@nixpkgs.nixlore.dev>
In-Reply-To: <35445@nixpkgs.nixlore.dev>
References: <35445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35445#issuecomment-385776233
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickHu said : 
> I had actually broken something in my ghc config, I'll close this now

And that fixed it for me too. (moving `~/.ghc` away) Should have tried that before creating this issue.
