From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swayfx-unwrapped: fix build with libinput 1.32.0
Date: Tue, 15 Dec 2026 11:58:18 +0000
Message-ID: <601865.c7734093374@nixpkgs.nixlore.dev>
In-Reply-To: <601865@nixpkgs.nixlore.dev>
References: <601865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601865#issuecomment-7734093374
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix is already in sway-unwrapped, would you be able to copy what they do there and add `?full_index=1`? Needed for fetchpatch2. Otherwise, looks good to me.
