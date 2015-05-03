From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sudo nix-channel --update fails on recent unstable-channel
Date: Sun, 03 May 2015 13:35:38 +0000
Message-ID: <7669.c98482235@nixpkgs.nixlore.dev>
In-Reply-To: <7669@nixpkgs.nixlore.dev>
References: <7669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7669#issuecomment-98482235
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems most likely related to the `nix-channel` tarball change I made. In your `~/.nix-channels` files, do you have a url and a name per channel or just a url? I didn't even realize the latter was possible until recently so that might be the culprit.

I'm going to be traveling all day so will have limited internet, but will try to look into the issue whenever I can. If necessary, I won't be heartbroken if someone reverts the change until we can sort it out.
