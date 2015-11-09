From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ssh pubkey login not working
Date: Mon, 09 Nov 2015 10:46:58 +0000
Message-ID: <10904.c155026293@nixpkgs.nixlore.dev>
In-Reply-To: <10904@nixpkgs.nixlore.dev>
References: <10904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10904#issuecomment-155026293
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the key is in /etc/ssh/authorized_keys.d/root but in 3 lines, is that correct?

That's likely the cause. At least `~/.ssh/known_hosts` uses one like per key.
