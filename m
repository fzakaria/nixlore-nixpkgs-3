From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE4 libraries duplication/inconsistency
Date: Sat, 21 Mar 2015 23:29:00 +0000
Message-ID: <6883.c84473227@nixpkgs.nixlore.dev>
In-Reply-To: <6883@nixpkgs.nixlore.dev>
References: <6883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6883#issuecomment-84473227
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ambrop72 Well, that's almost exactly what I suggested, so yes, that sounds good! I was just about to upload it after a few tests finish. I have `kde4` take a `kdelibs` parameter that is a complete `kdelibs` build, rather than version + source URL (in Nixpkgs we normally pass around derivations--built packages--rather than strings and things). I could go further and hide `kdeApps.kdelibs`, but I don't understand what the advantage of that is.
