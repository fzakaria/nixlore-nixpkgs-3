From: "RastislavKish" <RastislavKish@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Accessibility: blind user unable to install nixos
Date: Sun, 11 May 2025 11:34:52 +0000
Message-ID: <30760.c2869778982@nixpkgs.nixlore.dev>
In-Reply-To: <30760@nixpkgs.nixlore.dev>
References: <30760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30760#issuecomment-2869778982
X-GitHub-Login: RastislavKish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note while this article has *some* fair points, I very much dislike its tone and quite a few of its comments / conclusions are strongly misleading or straight incorrect.

The good news for NixOS is that GNOME 48 made it into the staging process. If there are no major issues and it appears in 25.05, this will be a major jump forward in accessibility, because GNOME 48 got a lot of a11y work. We will be able to use the terminal as well as the text editor, so blind users will be able to install directly from a config file again without needing to introduce additional packages.

I'm not sure whether there has been any work on including speakup into the headless distribution of NixOS, this will hopefully be the last major challenge to tackle. All the components already do exist, Debian or Archlinux are some good and working examples of how can it be done.
