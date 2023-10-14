From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling persistent user instance systemd
Date: Sat, 14 Oct 2023 15:53:50 +0000
Message-ID: <3702.c1762994496@nixpkgs.nixlore.dev>
In-Reply-To: <3702@nixpkgs.nixlore.dev>
References: <3702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3702#issuecomment-1762994496
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is amazing that this option exists, thank you!

I noticed, however, that it is not persistent when using a temporal root file system. Other options related to users are persistent. Is this behavior desired? Can it even be changed?

I can restore `/var/lib/systemd/linger` on boot, and all is fine, but just wanted to bring up this thought. Cheers!
