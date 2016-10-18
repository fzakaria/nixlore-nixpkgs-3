From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Wayland Support
Date: Tue, 18 Oct 2016 22:41:55 +0000
Message-ID: <5071.c254660642@nixpkgs.nixlore.dev>
In-Reply-To: <5071@nixpkgs.nixlore.dev>
References: <5071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5071#issuecomment-254660642
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that GDM from #19081 uses wayland instead of X (at least for the login screen).
Maybe a fellow wayland user want's to test it to get a x-less system (minus xwayland :smile:)?
The session file has to be placed in a folder named `wayland-session` to make gdm aware of its wayland nature ([relevant source](https://github.com/GNOME/gdm/blob/c1211abe5e3c6b5429efec70ce31bbbdcb957560/daemon/gdm-session.c#L3019))
