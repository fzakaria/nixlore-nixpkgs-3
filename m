From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] msmtp: 1.6.4 -> 1.6.6 and make it nix friendly
Date: Mon, 06 Mar 2017 19:03:17 +0000
Message-ID: <23265.c284497360@nixpkgs.nixlore.dev>
In-Reply-To: <23265@nixpkgs.nixlore.dev>
References: <23265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23265#issuecomment-284497360
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is `netcat` is an alias to `netcat-openbsd`, which depends on libbsd.
