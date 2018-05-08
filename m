From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Radeon graphics ring stalled issue
Date: Tue, 08 May 2018 09:45:53 +0000
Message-ID: <39573.c387347249@nixpkgs.nixlore.dev>
In-Reply-To: <39573@nixpkgs.nixlore.dev>
References: <39573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39573#issuecomment-387347249
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Extra kernel parameters can be put into `boot.kernelParams` in your `configuration.nix`.
