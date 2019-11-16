From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suspend to RAM doesn't work with NVidia Prime / Thinkpad P1 Gen2
Date: Sat, 16 Nov 2019 14:59:53 +0000
Message-ID: <73494.c554644830@nixpkgs.nixlore.dev>
In-Reply-To: <73494@nixpkgs.nixlore.dev>
References: <73494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73494#issuecomment-554644830
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally for me, suspend for RAM on NVIDIA has always been "glitchy". I suppose that this issue will remain as long as we use the default power management instead of systemd-based one NVIDIA recommends.
