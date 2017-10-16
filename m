From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A GNOME Shell extension breaks GNOME Shell
Date: Mon, 16 Oct 2017 07:56:06 +0000
Message-ID: <30022.c336808814@nixpkgs.nixlore.dev>
In-Reply-To: <30022@nixpkgs.nixlore.dev>
References: <30022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30022#issuecomment-336808814
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have not yet made any upstream reports, but here is some new development of the story.

After upgrading today to `nixos-17.09.1716.68ef4b14bc`, GNOME Shell started kicking me out even with `system-monitor` extension disabled.  If i boot previous generation, GNOME Shell starts as before.

I have not yet tried to find the exact cause this time.

*Update.*

Here are some quick observations:

1. When `system-monitor` extension is disabled, i can log into GNOME Shell if network is disconnected. Once i plug in cable Ethernet or connect WiFi, i get kicked out to the login prompt.

2. This happens even even if i disable *all* GNOME Shell extensions with Tweak Tool.

3. This does not happen with a fresh user account.
