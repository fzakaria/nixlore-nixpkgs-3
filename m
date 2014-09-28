From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fontconfig incompatibilities
Date: Sun, 28 Sep 2014 09:25:41 +0000
Message-ID: <2050.c57079978@nixpkgs.nixlore.dev>
In-Reply-To: <2050@nixpkgs.nixlore.dev>
References: <2050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2050#issuecomment-57079978
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, IMO our 2.11 should _not_ read `/etc/fonts/fonts.conf`, as incompatible config may be there. That is still my aim. The problem I have (and your changes don't fix it) is that fontconfig still searches for config in there even if I set sysconfdir to whatever I want.
