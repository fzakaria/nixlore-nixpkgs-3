From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa fails to (cross-)compile
Date: Wed, 27 May 2020 06:00:42 +0000
Message-ID: <88961.c634446596@nixpkgs.nixlore.dev>
In-Reply-To: <88961@nixpkgs.nixlore.dev>
References: <88961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88961#issuecomment-634446596
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixing cross-builds for complex packages like mesa might turn out to be hard, especially in our default feature-ful config.  My motivation for aarch64 there isn't high, as we have natively compiled version from Hydra and even https://github.com/nix-community/aarch64-build-box
