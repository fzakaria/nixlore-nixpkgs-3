From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lkl: 2017-10-18 -> 2017-11-10, make-disk-image: do not fake time for cptofs
Date: Mon, 13 Nov 2017 00:18:16 +0000
Message-ID: <31537.c343780849@nixpkgs.nixlore.dev>
In-Reply-To: <31537@nixpkgs.nixlore.dev>
References: <31537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31537#issuecomment-343780849
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been meaning to look into the EC2 test for a while, but I don't really have a machine that can virtualize linux nicely, so it's hard for me to experiment for now. I'm guessing we just need to make sure some of its dependencies are in the store, but it's hard to tell what it wants from the log.
