From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AWS stage-1 xen modprobe errors
Date: Thu, 23 May 2024 09:02:19 +0000
Message-ID: <46881.c2126595859@nixpkgs.nixlore.dev>
In-Reply-To: <46881@nixpkgs.nixlore.dev>
References: <46881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46881#issuecomment-2126595859
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay so there are still instances that use `xen` (`t2.micro` for example). However I am 99% sure that udev will load the kernel driver for us and we don't need to manually load it at all. I'll make a PR and verify it on a `t2.micro` instance.
