From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: Steam openssl fix
Date: Tue, 21 Feb 2017 22:57:39 +0000
Message-ID: <23034.c281510045@nixpkgs.nixlore.dev>
In-Reply-To: <23034@nixpkgs.nixlore.dev>
References: <23034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23034#issuecomment-281510045
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar I was thinking it would suppress the warning if you preloaded from the chroot and used `$LIB`, but if that requires ld.so changes then it's even less attractive.

I'll push a new version with openssl-steam reverted, since it's unlikely to ever be needed again, and remove WIP.
