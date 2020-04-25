From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-rock64: kernel for Rock64 and RockPro64 systems
Date: Sat, 25 Apr 2020 17:18:33 +0000
Message-ID: <86007.c619412421@nixpkgs.nixlore.dev>
In-Reply-To: <86007@nixpkgs.nixlore.dev>
References: <86007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86007#issuecomment-619412421
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lopsided98 Fair enough - we can try to use the kernel directly from the ayufan-rock64/linux-kernel repo (that's what armbian is using and I saw no problems with PCIe there either). I had trouble compiling it against the current nixpkgs master, though.
