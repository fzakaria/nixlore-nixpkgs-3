From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposal: Split the all-packages.nix file
Date: Mon, 11 Jan 2021 12:08:34 +0000
Message-ID: <8801.c757911071@nixpkgs.nixlore.dev>
In-Reply-To: <8801@nixpkgs.nixlore.dev>
References: <8801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8801#issuecomment-757911071
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It created an ugly asymmetry between packages with and without overrides. So to override a package you had to override both `auto-packages.nix` and `all-packages.nix`.
