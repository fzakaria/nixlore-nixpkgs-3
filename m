From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Radeon issue with latest kernel?
Date: Mon, 09 Oct 2017 17:58:50 +0000
Message-ID: <30188.c335236650@nixpkgs.nixlore.dev>
In-Reply-To: <30188@nixpkgs.nixlore.dev>
References: <30188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30188#issuecomment-335236650
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The longterm kernels occasionally do get changes that break stuff, unfortunately.

Well, based on my testing, I don't think it's _only_ the kernel, because when I downgraded the kernel by itself, it was still broken. I think there is some intersection between kernel and Nixpkgs here. Firmware, maybe?
