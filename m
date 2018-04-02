From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: raspberrypifw binaries do not work on raspberrypi3
Date: Mon, 02 Apr 2018 21:19:09 +0000
Message-ID: <30026.c378049950@nixpkgs.nixlore.dev>
In-Reply-To: <30026@nixpkgs.nixlore.dev>
References: <30026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30026#issuecomment-378049950
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed the `raspberrypifw` package to only contain the firmware blobs and added a separate package `raspberrypi-tools` which builds the userland tools from the BSD3 source.

I tested that it compiles on AArch64, but don't have the hardware on hand right now (only RPi 1) so please test and close if it works now.
