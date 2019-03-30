From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] appimage-run improvements
Date: Sat, 30 Mar 2019 09:44:13 +0000
Message-ID: <57169.c478227561@nixpkgs.nixlore.dev>
In-Reply-To: <57169@nixpkgs.nixlore.dev>
References: <57169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57169#issuecomment-478227561
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If that list is canonical, is it not the responsibility of the packager to make sure that all other libraries are part of the package? If so, perhaps I should nudge the chaps at Synfig...

Yes, they should have included `libtool`. They probably didn't notice because it is a dependency of `pulseaudio` and therefore practically any system will have it anyway.
