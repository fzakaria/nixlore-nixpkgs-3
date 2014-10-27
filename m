From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boot.tmpSize option to adjust tmpfs size at /tmp
Date: Mon, 27 Oct 2014 10:19:27 +0000
Message-ID: <4593.c60572356@nixpkgs.nixlore.dev>
In-Reply-To: <4593@nixpkgs.nixlore.dev>
References: <4593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4593#issuecomment-60572356
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I only used the `size` mount option, but that's not really useful. If I set it too low (smaller than physical RAM) builds just fail when out of disk space.If I raise the limit (to ram + part of swap), system becomes dead slow at times.
