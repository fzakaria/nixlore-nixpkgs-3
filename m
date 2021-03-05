From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Request ZFS/LUKS passwords via Plymouth
Date: Fri, 05 Mar 2021 20:54:33 +0000
Message-ID: <88789.c791682308@nixpkgs.nixlore.dev>
In-Reply-To: <88789@nixpkgs.nixlore.dev>
References: <88789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88789#issuecomment-791682308
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andersk probably, but there's a bit of a gridlock going on between all the systemd initrd changes. It'd be nice to have plymouth password prompts for the time being, and do the proper thing when the systemd-related issues are resolved.

Let's not [shave yaks](https://projects.csail.mit.edu/gsb/old-archive/gsb-archive/gsb2000-02-11.html) ;)
