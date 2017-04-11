From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Overlays breaks `nix-env -qa` (error in `callPackageWith`)
Date: Tue, 11 Apr 2017 10:00:39 +0000
Message-ID: <24820.c293210782@nixpkgs.nixlore.dev>
In-Reply-To: <24820@nixpkgs.nixlore.dev>
References: <24820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24820#issuecomment-293210782
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to @srhb I have learned that `nix-env -qa -f ~/.config/nixpkgs/pin.nix` will work. That's probably a good indication that the issue is not related to the `overlays` per se. 

Still it seems odd to me that `nix-env -qa` breaks because of something that is installed.
