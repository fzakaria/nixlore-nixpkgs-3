From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue for Raspberry Pi 3B+ and the latest kernel
Date: Fri, 23 Aug 2019 13:41:31 +0000
Message-ID: <66960.c524319790@nixpkgs.nixlore.dev>
In-Reply-To: <66960@nixpkgs.nixlore.dev>
References: <66960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66960#issuecomment-524319790
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With the `linuxPackages_latest` my doesn't boot and get stack at `Starting the linux kernel...`. Let me know I can help you with debugging.

"my" what? :) If this is not for the 3B+ (or 3A+ I assume would fail, too), it's likely to be another issue.

Under ideal conditions, you would have a serial log output from u-boot up to when it fails.
