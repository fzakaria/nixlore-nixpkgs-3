From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Linux Integrity Management NixOS module
Date: Thu, 07 Jan 2016 14:03:56 +0000
Message-ID: <12036.c169672830@nixpkgs.nixlore.dev>
In-Reply-To: <12036@nixpkgs.nixlore.dev>
References: <12036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12036#issuecomment-169672830
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin My aim was to model the whole feature set of IMA/EVM. Unfortunately, I couldn't finish it back then, but here is what I currently have:
https://github.com/ts468/nixpkgs/blob/upstream.ima/nixos/modules/system/boot/ima.nix

If I remember correctly, then we would also need some extensions for the nix store to save extended file attributes.

And, there is also TrustedGRUB in NixOS, in case you've got a TPM.
