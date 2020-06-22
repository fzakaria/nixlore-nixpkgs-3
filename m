From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xdg-desktop-portal: 1.6.0 -> 1.7.2
Date: Mon, 22 Jun 2020 11:10:26 +0000
Message-ID: <88598.c647449738@nixpkgs.nixlore.dev>
In-Reply-To: <88598@nixpkgs.nixlore.dev>
References: <88598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88598#issuecomment-647449738
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As @jsravn commented in https://github.com/NixOS/nixpkgs/issues/91218#issuecomment-647385960, this should be the missing component to get Chromium to screenshare on wayland.

@hedning, not sure if I understand what you're suggesting.

 - nixpkgs master uses `flatpak` 1.6.3 (their latest release is 1.7.3)
 - nixpkgs master uses `xdg-desktop-portal-gtk` 1.6.0 (their latest release is 1.7.1)
 - this PR bumps `xdg-desktop-portal` to 1.7.2 (their latest release)

I think it'd make sense to bump `xdg-desktop-portal-gtk` and `flatpak` to their latest 1.7.x releases, so `xdg-desktop` and `xdg-desktop-portal[-gtk]` all use 1.7.x versions.

@betaboon, do you want to add this to this PR, or should I create a followup commit?
