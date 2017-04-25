From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-image: switch to use the common make-disk-image.nix
Date: Tue, 25 Apr 2017 18:00:42 +0000
Message-ID: <25197.c297114523@nixpkgs.nixlore.dev>
In-Reply-To: <25197@nixpkgs.nixlore.dev>
References: <25197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25197#issuecomment-297114523
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fadenb ouch, that doesn't make me feel much better about removing it, but at some point I guess we'll need to test the straightforward thing if we don't want to be stuck forever with arcane arithmetic that nobody understands 😄 note that I still haven't upgraded to the latest qemu, so it might still be odd until we do that. I'll be at my other computer this evening and can make that change then, but if you end up testing before that, can you make sure to check with the latest qemu?
