From: "Soundtoxin" <Soundtoxin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: some programs ignoring my gtk theme
Date: Mon, 13 Apr 2020 21:57:20 +0000
Message-ID: <85135.c613117591@nixpkgs.nixlore.dev>
In-Reply-To: <85135@nixpkgs.nixlore.dev>
References: <85135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85135#issuecomment-613117591
X-GitHub-Login: Soundtoxin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> you are mixing QT and GTK based apps in your screenshots.

No... I am not doing that. There exists a QT variant of pcmanfm, but I'm using the regular pcmanfm package, not pcmanfm-qt. The other thing failing to be themed literally has gtk in its name, and the themes I'm selecting are gtk themes. (and I see visual changes clicking between adwaita-dark and arc theme, just only in 2/4 of the programs mentioned instead of 4/4)

I'll try your suggestion and see if I can get anything different to happen.

edit: I'm using home-manager, but I've already got gnome3.adwaita-icon-theme installed (this is of course why it shows up in my gtk themes in lxappearance, as seen in my screenshots). Are you sure it's necessary to explicitly list gtk3? Seems like the sort of thing that would be pulled in as-needed.
I added the env var to my .zprofile but I am in the middle of some things and don't feel like logging out right now. (and just sourcing the file and restarting transmission-remote-gtk didn't fix the theme, but I'm not surprised by that)
