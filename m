From: "notisrac" <notisrac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Live USB/DVD fails in UEFI mode
Date: Wed, 06 Mar 2024 23:47:34 +0000
Message-ID: <7132.c1982057819@nixpkgs.nixlore.dev>
In-Reply-To: <7132@nixpkgs.nixlore.dev>
References: <7132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7132#issuecomment-1982057819
X-GitHub-Login: notisrac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my T100HA with ```nixos-gnome-23.11-x86_64``` (```23.11.5060.617579a78725```) when I select anything from the menu it just reboots. However the speed of the boot GUI was decent.
The ```set textmode=true``` trick worked for me as well.
