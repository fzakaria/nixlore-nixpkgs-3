From: "mdedetrich" <mdedetrich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suspend to RAM doesn't work with NVidia Prime / Thinkpad P1 Gen2
Date: Sat, 16 Nov 2019 15:20:04 +0000
Message-ID: <73494.c554646485@nixpkgs.nixlore.dev>
In-Reply-To: <73494@nixpkgs.nixlore.dev>
References: <73494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73494#issuecomment-554646485
X-GitHub-Login: mdedetrich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eadwu 
>  I suppose that this issue will remain as long as we use the default power management instead of systemd-based one NVIDIA recommends.

Can you expand on this, what power management does NixOS use? Is it possible for NixOS to use the systemd based power management currently?

Ah I suppose you mean https://download.nvidia.com/XFree86/Linux-x86_64/435.17/README/powermanagement.html, will update the issue with this as a reference
