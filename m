From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syslinux: change serial bit rate to 115200
Date: Thu, 28 Mar 2019 21:31:17 +0000
Message-ID: <58196.c477778815@nixpkgs.nixlore.dev>
In-Reply-To: <58196@nixpkgs.nixlore.dev>
References: <58196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58196#issuecomment-477778815
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mostly saw 9600 (painfully slow) or 115200 baudrates in the wild.

As a lot of other distros already use 115200 or switched to it, we should probably, too.

So :+1: for me too :-)

@samueldr do you want to add this to the 19.03 installer, too?
