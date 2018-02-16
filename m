From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing-inotify is deprecated
Date: Fri, 16 Feb 2018 22:59:34 +0000
Message-ID: <34957.c366382992@nixpkgs.nixlore.dev>
In-Reply-To: <34957@nixpkgs.nixlore.dev>
References: <34957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34957#issuecomment-366382992
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a user of that package I rather have that option deprecated with having to enable fsWatcherEnabled myself (and an explanation how to do that).

I personally would find it more annoying to have my config touched by NixOS when I don't expect it, than to have the inotify feature turned off after switching to a new channel.

I think it would be very confusing if only this one option was controlled by a NixOS option.
