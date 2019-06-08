From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: graphical iso: xorg fails to start in virtualbox with "screens found but none have a usable configuration"
Date: Sat, 08 Jun 2019 00:09:10 +0000
Message-ID: <62839.c500074631@nixpkgs.nixlore.dev>
In-Reply-To: <62839@nixpkgs.nixlore.dev>
References: <62839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62839#issuecomment-500074631
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps we should just move that from virtualbox-demo.nix to virtualbox-image.nix? There's not a clear differentiation between the two. I would recommend just using the pre-built .ova files, which use virtualbox-demo.nix.
