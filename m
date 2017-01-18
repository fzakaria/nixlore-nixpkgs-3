From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xf86-video-intel: release is very old and possibly incompatible with current kernel; consider building from git?
Date: Wed, 18 Jan 2017 13:52:46 +0000
Message-ID: <21953.c273480274@nixpkgs.nixlore.dev>
In-Reply-To: <21953@nixpkgs.nixlore.dev>
References: <21953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21953#issuecomment-273480274
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're using a recent git snapshot of the intel driver in our nixpkgs fork and can confirm that it doesn't really improve stability. I've a Thinkpad X250 and experience some graphics "smearing" from time to time. Using a different acceleration architecture like SNA, I experience frequent freezes requiring a cold reboot.

I haven't thought of using the modesetting driver. I will try and report back.
