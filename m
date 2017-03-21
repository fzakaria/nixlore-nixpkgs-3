From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When and why did NixOS stop keeping the booted-system bootable?
Date: Tue, 21 Mar 2017 12:18:20 +0000
Message-ID: <24158.c288061335@nixpkgs.nixlore.dev>
In-Reply-To: <24158@nixpkgs.nixlore.dev>
References: <24158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24158#issuecomment-288061335
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't remember that. In any case it wouldn't work very well, because after the next reboot, the "previous" configuration recorded in the GRUB menu could be garbage collected, leading to a broken menu entry.
