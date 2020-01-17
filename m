From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotifyd: enable dbus features, fix playback issues
Date: Fri, 17 Jan 2020 20:08:41 +0000
Message-ID: <77853.c575776544@nixpkgs.nixlore.dev>
In-Reply-To: <77853@nixpkgs.nixlore.dev>
References: <77853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77853#issuecomment-575776544
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> change is slightly bad for security

why would it be bad for security? I don't mind if we could get the other way to work, but I copied this from @colemickens's patch as that was the only way I could get it working.

> I remember that the last attempt of adding the dbus features caused problems for spotifyd when X11 is not present

we could make it optional, but what's the point of spotifyd if there's no way of controlling it without the Spotify app? I guess if you're controlling it from your phone?
