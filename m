From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When and why did NixOS stop keeping the booted-system bootable?
Date: Tue, 21 Mar 2017 12:01:51 +0000
Message-ID: <24158.c288057702@nixpkgs.nixlore.dev>
In-Reply-To: <24158@nixpkgs.nixlore.dev>
References: <24158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24158#issuecomment-288057702
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is a GC root, but at some point there was an entry «Previous boot» or something like that in GRUB — no longer. Apparently the generation used for the previous boot is also not guaranteed to be available under it number.
