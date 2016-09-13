From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grub + efi broken
Date: Tue, 13 Sep 2016 18:45:30 +0000
Message-ID: <16374.c246782834@nixpkgs.nixlore.dev>
In-Reply-To: <16374@nixpkgs.nixlore.dev>
References: <16374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16374#issuecomment-246782834
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is a commit in the works that should be able to helpful when installing a UEFI system from a non-UEFI booted system or simply when one does not want to deal with the stateful messiness of efivars: https://github.com/obadz/nixpkgs/commit/45e219d03f80a0050b0a2b645a7ab72285d0cb7e
