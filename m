From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-cloud-sdk can't install on macOS
Date: Wed, 15 Nov 2017 12:09:56 +0000
Message-ID: <31679.c344574016@nixpkgs.nixlore.dev>
In-Reply-To: <31679@nixpkgs.nixlore.dev>
References: <31679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31679#issuecomment-344574016
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ilya-kolpakov [nixos/modules/virtualisation/google-compute-config.nix](https://github.com/NixOS/nixpkgs/blob/3855b7977c3f987d6c09bc809e33073d64956f72/nixos/modules/virtualisation/google-compute-config.nix) - it's placed wrongly. I can't check my Google instance right now but I think that file was imported into my configuration when I did rebuilds from the guest.
