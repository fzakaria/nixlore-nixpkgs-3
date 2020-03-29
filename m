From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ibus: add ibus portal if portals are enabled
Date: Sun, 29 Mar 2020 10:38:23 +0000
Message-ID: <83625.c605616250@nixpkgs.nixlore.dev>
In-Reply-To: <83625@nixpkgs.nixlore.dev>
References: <83625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83625#issuecomment-605616250
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not change anything to #75120: without `IBUS_USE_PORTAL` there is a delay, with it there is no delay. Tested on XFCE+i3.
