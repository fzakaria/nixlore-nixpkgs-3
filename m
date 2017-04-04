From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: WiFi broken in current nixos-unstable
Date: Tue, 04 Apr 2017 07:08:51 +0000
Message-ID: <24500.c291413738@nixpkgs.nixlore.dev>
In-Reply-To: <24500@nixpkgs.nixlore.dev>
References: <24500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24500#issuecomment-291413738
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've new information. After reverting to the NixOS old version, the same problem occurred again! A reboot fixed it. So whatever it is that causes my WiFi to misbehave, it's clearly not related to that particular NixOS version I reported above, and it actually looks like an issue in the kernel and/or the wpa_supplicant code a.k.a. upstream software.
