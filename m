From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: exfat is marked as broken
Date: Sat, 13 Feb 2021 16:44:03 +0000
Message-ID: <53678.c778643379@nixpkgs.nixlore.dev>
In-Reply-To: <53678@nixpkgs.nixlore.dev>
References: <53678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53678#issuecomment-778643379
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just got this error trying to upgrade the kernel from 5.4 to 5.10. I had to look it up on github to see that it's not necessary since 5.7: https://github.com/NixOS/nixpkgs/blob/9c213398b312e0f0bb9cdf05090fd20223a82ad0/pkgs/os-specific/linux/exfat/default.nix#L8-L11
Maybe the error message could be improved somehow?
Otherwise hopefully this comment will help other people running into the same issue.
