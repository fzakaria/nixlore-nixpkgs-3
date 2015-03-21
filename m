From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE4 libraries duplication/inconsistency
Date: Sat, 21 Mar 2015 23:50:16 +0000
Message-ID: <6883.c84474946@nixpkgs.nixlore.dev>
In-Reply-To: <6883@nixpkgs.nixlore.dev>
References: <6883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6883#issuecomment-84474946
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But, I do suspect there is a difference between the kde4 and kdeApps expressions for kdelibs, which is the underlying cause for the style problem I'm seeing. Could be that getting everything to use kdeApps.kdelibs will just make it broken for all apps. So from this perspective I prefer reusing the kde4 derivation. But I suppose we could always debug and fix it.
