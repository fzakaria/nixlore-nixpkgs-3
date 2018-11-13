From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Intel graphics performance degraded after upgrade to kernel 4.14
Date: Tue, 13 Nov 2018 06:19:24 +0000
Message-ID: <31999.c438151056@nixpkgs.nixlore.dev>
In-Reply-To: <31999@nixpkgs.nixlore.dev>
References: <31999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31999#issuecomment-438151056
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1
I believe I am also affected by this same issue on release-18.09.
When on the stock kernel, my laptop display runs at 48hz, even when xrandr reports 60.
(Intel HD Graphics 620)

Currently avoiding the issue thanks to this patch I apply locally:
https://bugs.freedesktop.org/attachment.cgi?id=135277
