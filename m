From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: fix cross compilation after switch to gcc 7
Date: Tue, 20 Feb 2018 16:35:18 +0000
Message-ID: <35091.c367036548@nixpkgs.nixlore.dev>
In-Reply-To: <35091@nixpkgs.nixlore.dev>
References: <35091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35091#issuecomment-367036548
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I should mention that I have noticed that the `gcc7` build segmentation faults when cross-compiled for ARMv7.
