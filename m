From: "rolfschr" <rolfschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kde5: cannot modify screen, kscreen is missing
Date: Sun, 07 May 2023 04:37:29 +0000
Message-ID: <11244.c1537287307@nixpkgs.nixlore.dev>
In-Reply-To: <11244@nixpkgs.nixlore.dev>
References: <11244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11244#issuecomment-1537287307
X-GitHub-Login: rolfschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had this issue on NixOS 22.11 and wasn't able to resolve it by installing manually `kscreen`. However, I also manually installed libkscreen (`sudo nix-env -iA libsForQt5.libkscreen`) and after rebooting it worked.
