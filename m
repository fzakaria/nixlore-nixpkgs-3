From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell-xmobar: build with mpd support
Date: Sat, 17 May 2014 21:48:00 +0000
Message-ID: <2677.c43425049@nixpkgs.nixlore.dev>
In-Reply-To: <2677@nixpkgs.nixlore.dev>
References: <2677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2677#issuecomment-43425049
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a note, please be careful about what you put on a branch. I merged the VirtualBox commit (on accident) because I glanced and didn't see it included with the benign mpd change. But I didn't want to merge it without a little testing first.

I'll test it a little and un-revert the VirtualBox upgrade, but yes, please do be careful about throwing unrelated commits together in the future.
