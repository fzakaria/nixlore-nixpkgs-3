From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Grub Update
Date: Sun, 31 Aug 2014 11:35:58 +0000
Message-ID: <2449.c53985166@nixpkgs.nixlore.dev>
In-Reply-To: <2449@nixpkgs.nixlore.dev>
References: <2449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2449#issuecomment-53985166
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would recommend simply stripping out the logic that disables the kernel copying if there is a search command. Simply always copy kernels if /boot and / are on a different partition, end of story. The rest of the grub update is probably fine.
