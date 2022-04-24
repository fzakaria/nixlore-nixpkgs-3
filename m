From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DNS: regular problems again (unknown/captive APs)
Date: Sun, 24 Apr 2022 15:51:19 +0000
Message-ID: <63754.c1107867617@nixpkgs.nixlore.dev>
In-Reply-To: <63754@nixpkgs.nixlore.dev>
References: <63754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63754#issuecomment-1107867617
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am experiencing an issue where occasionally (often when reconnecting to a wireless network after sleep etc) Chromium, and only Chromium, will get in a bad state where it can't resolve anything, and must be restarted. nixos-unstable, ~~networkmanager~~ just wpa_supplicant, no systemd-resolved. I am wondering if this is a related issue.
