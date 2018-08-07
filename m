From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra evals of nixpkgs:trunk take over 5 hours
Date: Tue, 07 Aug 2018 07:22:46 +0000
Message-ID: <44574.c410960012@nixpkgs.nixlore.dev>
In-Reply-To: <44574@nixpkgs.nixlore.dev>
References: <44574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44574#issuecomment-410960012
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could try to find some command with noticeable resource increase (like `nix-instantiate -A somePackage --dry-run`) and bisect with that.
