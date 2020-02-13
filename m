From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [19.09] zfs: 0.8.2 -> 0.8.3
Date: Thu, 13 Feb 2020 11:07:09 +0000
Message-ID: <79938.c585672728@nixpkgs.nixlore.dev>
In-Reply-To: <79938@nixpkgs.nixlore.dev>
References: <79938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79938#issuecomment-585672728
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually we should not been affected by the SIMD patch because I simply patched the kernel to expose the fpu functions needed by ZFS. I might have not backported those to stable though.
