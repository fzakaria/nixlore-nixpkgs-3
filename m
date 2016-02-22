From: "Pleune" <Pleune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Resume from hibernate fails in LVM on LUKS setup
Date: Mon, 22 Feb 2016 15:28:05 +0000
Message-ID: <8803.c187229346@nixpkgs.nixlore.dev>
In-Reply-To: <8803@nixpkgs.nixlore.dev>
References: <8803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8803#issuecomment-187229346
X-GitHub-Login: Pleune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that this fix works. However, I'm running a very default configuration.

No disk encrypting, just a standard install / partitions.

Here is my config file: http://pastebin.com/bZBnUfaF
I have two partitions, swap and everything else, defined correctly in hardware-configuration.nix
