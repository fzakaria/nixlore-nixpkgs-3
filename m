From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] icepeak: init at 0.7.2
Date: Thu, 12 Mar 2020 02:08:26 +0000
Message-ID: <79155.c597970330@nixpkgs.nixlore.dev>
In-Reply-To: <79155@nixpkgs.nixlore.dev>
References: <79155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79155#issuecomment-597970330
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rkrzr This is looking good, but you'll need to do one more thing.

Please mark `icepeak` (and its dependency `sqlite-simple`) as non-broken.

Here's a video showing how to do this:

https://discourse.nixos.org/t/video-tutorial-how-to-fix-broken-haskell-packages-in-nix/3968
