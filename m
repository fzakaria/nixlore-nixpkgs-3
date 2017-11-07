From: "MrSorcus" <MrSorcus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: List-generations empty.
Date: Tue, 07 Nov 2017 15:03:55 +0000
Message-ID: <31351.c342510068@nixpkgs.nixlore.dev>
In-Reply-To: <31351@nixpkgs.nixlore.dev>
References: <31351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31351#issuecomment-342510068
X-GitHub-Login: MrSorcus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. Sorry, but how to delete old generations from uefi|grub?
`nix-collect-garbage -d`? Or `nix-store --gc`?
With grub2 after using both commands, entries not deleted from grub menu.
