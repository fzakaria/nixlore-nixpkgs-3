From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mounting /nix/store and updating grub results into unbootable system
Date: Tue, 26 Apr 2016 11:12:24 +0000
Message-ID: <14999.c214705419@nixpkgs.nixlore.dev>
In-Reply-To: <14999@nixpkgs.nixlore.dev>
References: <14999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14999#issuecomment-214705419
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could add a check to the grub install if kernel path really exists (and similarlly for others). That essentially is a sanity check we always want to do.
