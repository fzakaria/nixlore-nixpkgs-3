From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin-icon-theme: init at 15.12.52
Date: Thu, 01 Mar 2018 17:34:28 +0000
Message-ID: <36142.c369668561@nixpkgs.nixlore.dev>
In-Reply-To: <36142@nixpkgs.nixlore.dev>
References: <36142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36142#issuecomment-369668561
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using "systemsettings5" to explore/set icon themes, I noticed:

* Looks like the papirus-icon-theme needs to be propagated, otherwise the theme is missing icons
* Many messages are printed regarding: `Invalid Type= "fixed" line for icon theme:  "/home/will/.nix-profile/share/icons/deepin/status/96/"`-- this doesn't happen with the other icon themes.  Is this a problem or something we can fix?
