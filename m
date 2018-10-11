From: "ShiroDN" <ShiroDN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable - luks ssh unlock bug
Date: Thu, 11 Oct 2018 20:38:25 +0000
Message-ID: <47529.c429109974@nixpkgs.nixlore.dev>
In-Reply-To: <47529@nixpkgs.nixlore.dev>
References: <47529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47529#issuecomment-429109974
X-GitHub-Login: ShiroDN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actualy, I am unlocking manualy by invoking `cryptsetup-askpass`. I plan to migrate my home server from Archlinux to NixOS, so I am trying to test my setup in vps.

The 18.09beta output is alright. I paste it there only for comparison.

Thanks for the fix and tip on tinyssh, I was wondering why my ed25519 key didn't worked with dropbear at my first attempt.
