From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sd-image: Fix Raspberry Pi 4 image builder
Date: Sun, 21 Jun 2020 02:53:00 +0000
Message-ID: <78090.c647070987@nixpkgs.nixlore.dev>
In-Reply-To: <78090@nixpkgs.nixlore.dev>
References: <78090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78090#issuecomment-647070987
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you can reproduce your issues, can you validate that, with #90119 in the commit you are using to build the image, the installer image works as expected?

It should now:

 * Mount the boot partition correctly
 * Use a less confusing label for the boot partition
