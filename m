From: "exi" <exi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xserver: make xkbdir configurable
Date: Sat, 26 Dec 2015 01:17:53 +0000
Message-ID: <11930.c167269347@nixpkgs.nixlore.dev>
In-Reply-To: <11930@nixpkgs.nixlore.dev>
References: <11930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11930#issuecomment-167269347
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@devhell What would be the correct way to solve this? Create a separate environment that is not a derivation that will be used to host the mentioned files?
That would have to be wired up inside the xkeyboard_config build process and seems pretty ugly to me.
