From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] virtualbox: 5.2.14 -> 5.2.22
Date: Sun, 09 Dec 2018 17:29:06 +0000
Message-ID: <51669.c445555742@nixpkgs.nixlore.dev>
In-Reply-To: <51669@nixpkgs.nixlore.dev>
References: <51669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51669#issuecomment-445555742
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this broke [VirtualBox-GuestAdditions](https://hydra.nixos.org/build/85573631) unfortunately.

The last upgrade fixed up the patches apparently: dd53d0f1a0c3b150592375955847bf50797d1a77. cc @NeQuissimus authored that last upgrade.
