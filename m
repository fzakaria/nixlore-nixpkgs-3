From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3 improvements
Date: Thu, 17 Apr 2014 12:35:51 +0000
Message-ID: <247.c40709038@nixpkgs.nixlore.dev>
In-Reply-To: <247@nixpkgs.nixlore.dev>
References: <247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247#issuecomment-40709038
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] gnome-terminal by default has broken text/background color which makes typed text unreadable. It's either an upstream bug, or a bad default configuration in gsettings to be overridden. Looking into debian might help.
- [ ] Icons of user-installed applications are missing from the gnome-shell activity
- [x] Baobab has priority over nautilus for opening directories. The `mimeinfo.cache` decides the priority, however the file is created in `system-path` by `update-desktop-database`. See #2315 
- [x] Seahorse crashes when clicking on a private key found from the gnome-shell search. 
- [ ] Grilo upnp does not show in the totem sidebar
