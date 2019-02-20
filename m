From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 5.2.28 -> 6.0.6
Date: Wed, 20 Feb 2019 21:16:40 +0000
Message-ID: <53120.c465757419@nixpkgs.nixlore.dev>
In-Reply-To: <53120@nixpkgs.nixlore.dev>
References: <53120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53120#issuecomment-465757419
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I gave this a spin. It's pretty much unusable for me, I had to rollback.

Issues:

  - Video was flickering, everything is much slower
  - Guest additions doesn't install, gets an network error
  - Couldn't get oracle vm extension to work for usb 2.0 support
