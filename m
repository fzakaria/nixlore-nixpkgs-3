From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-loader: fix search paths in suid processes
Date: Sun, 19 Feb 2017 22:26:56 +0000
Message-ID: <23003.c280954892@nixpkgs.nixlore.dev>
In-Reply-To: <23003@nixpkgs.nixlore.dev>
References: <23003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23003#issuecomment-280954892
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, already. Seems my memory is flaky from my old `NIX_CFLAGS_COMPILE` patch, so -- sorry for misleading again.

Can't we just set fallback to `${mesa.driverLink}/share:/usr/share`? Should make no harm on NixOS and fix the problem.
