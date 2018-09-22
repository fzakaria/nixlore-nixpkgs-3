From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Network bridge setup fails on boot
Date: Sat, 22 Sep 2018 22:14:03 +0000
Message-ID: <30225.c423777107@nixpkgs.nixlore.dev>
In-Reply-To: <30225@nixpkgs.nixlore.dev>
References: <30225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30225#issuecomment-423777107
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SupraSummus are you still using this, and is it consistently working for you? I am using your configuration, but hostapd doesn't always add itself to the bridge. I generally can get it working by manually fiddling with bridge commands or by restarting hostapd (`systemctl stop hostapd`, `systemctl start hostapd`), though that doesn't consistently work (e.g. `systemctl restart hostapd` once had the effect of removing my ethernet interface from the bridge and adding wireless).
