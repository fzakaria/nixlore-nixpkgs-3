From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simple backup test suite, bup: enable make test
Date: Mon, 16 Sep 2013 14:49:26 +0000
Message-ID: <967.c24515443@nixpkgs.nixlore.dev>
In-Reply-To: <967@nixpkgs.nixlore.dev>
References: <967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/967#issuecomment-24515443
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perfect. We can reproduce it.
I'm using x64, tmpfs mounted on /tmp. My filesystem is btrfs/reiserfs (should not matter). 
This is my nix.conf: http://mawercer.de/tmp/nix.conf

Which is the best way to move on?
What do you think will help me to reproduce this result fastest?
Has anybody any idea where to start?
