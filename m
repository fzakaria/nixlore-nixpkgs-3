From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: Hide useless errors when waiting for zpool to be ready
Date: Thu, 18 Oct 2018 16:54:15 +0000
Message-ID: <48546.c431083856@nixpkgs.nixlore.dev>
In-Reply-To: <48546@nixpkgs.nixlore.dev>
References: <48546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48546#issuecomment-431083856
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you don't need the fifo for stdout actually. Or it might be easier to have a fifo for stdout and pipe stderr through grep directly.
