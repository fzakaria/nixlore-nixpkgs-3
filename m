From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix FAT32 partition issues on sd-image-based images
Date: Wed, 28 Nov 2018 23:51:50 +0000
Message-ID: <51158.c442651262@nixpkgs.nixlore.dev>
In-Reply-To: <51158@nixpkgs.nixlore.dev>
References: <51158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51158#issuecomment-442651262
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also this where this was copy-pasted from should be fixed as well:
````
nixos/modules/installer/cd-dvd/iso-image.nix:      mcopy -bpsvm -i "$out" ./* ::
````
