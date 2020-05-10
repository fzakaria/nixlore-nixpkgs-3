From: "cyplo" <cyplo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cannot boot linux_latest_hardened on lvm-on-luks anymore
Date: Sun, 10 May 2020 21:31:28 +0000
Message-ID: <87260.c626392800@nixpkgs.nixlore.dev>
In-Reply-To: <87260@nixpkgs.nixlore.dev>
References: <87260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87260#issuecomment-626392800
X-GitHub-Login: cyplo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heya, good news ! One kernel compilation later - I'm back to running `hardened` thanks to you :)
I tried the `sudo nixos-rebuild switch -I nixpkgs=/path` route and indeed it worked.

For the test - I think that would be awesome, to catch things like this in the future :)
