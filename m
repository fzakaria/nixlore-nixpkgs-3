From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: start on tty7 possibly fixing reload switch
Date: Fri, 11 Oct 2019 20:51:17 +0000
Message-ID: <70357.c541219650@nixpkgs.nixlore.dev>
In-Reply-To: <70357@nixpkgs.nixlore.dev>
References: <70357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70357#issuecomment-541219650
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce it 100% of times on latest unstable with Shell 3.34.1 (https://github.com/NixOS/nixpkgs/commits/3b33c6370a9f55b72356409bc5025af4aa7d4b91) as well. I tried switching to Wayland session. No matter how small (swapping `xsel` and `xsv` order in `systemPackages),` even with no units touched as fair as I could notice in the blink.
