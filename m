From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM xsessions doesn't work?
Date: Tue, 14 Mar 2017 17:46:12 +0000
Message-ID: <23848.c286503369@nixpkgs.nixlore.dev>
In-Reply-To: <23848@nixpkgs.nixlore.dev>
References: <23848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23848#issuecomment-286503369
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At all related to #18238? What happens if you have `services.xserver.desktopManager.xterm.enable = false`?
