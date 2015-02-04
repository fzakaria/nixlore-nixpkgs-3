From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termite: added a derivation to install the terminfo only.
Date: Wed, 04 Feb 2015 15:49:25 +0000
Message-ID: <6141.c72878612@nixpkgs.nixlore.dev>
In-Reply-To: <6141@nixpkgs.nixlore.dev>
References: <6141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6141#issuecomment-72878612
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can install the urxvt terminfo file by putting `rxvt_unicode.terminfo` into `systemPackages`. In this case you would not need ifs as Nix is lazy.
