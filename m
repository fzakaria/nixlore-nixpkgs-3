From: "simon-weber" <simon-weber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: duplicity: newly-enabled tests all fail
Date: Sun, 07 Jul 2019 23:13:11 +0000
Message-ID: <64416.c509038177@nixpkgs.nixlore.dev>
In-Reply-To: <64416@nixpkgs.nixlore.dev>
References: <64416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64416#issuecomment-509038177
X-GitHub-Login: simon-weber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, here you go: https://gist.github.com/simon-weber/3d09b3ef89739665953ba06c6294b8c7

I also noticed now the "out of pty devices" bit that's noted as being a problem on macs. I'm not really sure why that's happening on my system, though: as far as I can tell the ulimit is high enough to prevent it.
