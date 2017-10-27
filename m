From: "CosmicToast" <CosmicToast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Wayland Support
Date: Fri, 27 Oct 2017 14:17:31 +0000
Message-ID: <5071.c339984380@nixpkgs.nixlore.dev>
In-Reply-To: <5071@nixpkgs.nixlore.dev>
References: <5071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5071#issuecomment-339984380
X-GitHub-Login: CosmicToast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@robinvd `kde_wayland` isn't a command I'm aware of.

If you ran `kwin_wayland` (and got a black screen with a cursor) that's expected - kwin is *just* the window manager.

If you want a full plasma session, you want to run `startplasmacompositor`.

Consider checking [kde's wiki on the subject](https://community.kde.org/KWin/Wayland) (note: it's quite outdated (e.g it's no longer "tech-preview"), but the section you're interested in in this case is still helpful).
