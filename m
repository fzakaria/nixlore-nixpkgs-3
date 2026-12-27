From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: drop "ide" from virtualisation.qemu.diskInterface
Date: Sun, 27 Dec 2026 14:06:24 +0000
Message-ID: <607942.c8122193606@nixpkgs.nixlore.dev>
In-Reply-To: <607942@nixpkgs.nixlore.dev>
References: <607942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607942#issuecomment-8122193606
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see any value in supporting IDE. Let's just drop it. It never worked so we don't need to be cautious here IMO.
