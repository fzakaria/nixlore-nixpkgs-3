From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium fontconfig tries to read /etc/fonts/fonts.conf and fails
Date: Wed, 19 Nov 2014 16:30:47 +0000
Message-ID: <5050.c63668338@nixpkgs.nixlore.dev>
In-Reply-To: <5050@nixpkgs.nixlore.dev>
References: <5050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5050#issuecomment-63668338
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra if fontconfig didn't read `/etc/fonts/fonts.conf` but instead read `$out/etc/fonts.conf` like my first proposed approach this wouldn't have happened. Don't know how we can fix this case now.
