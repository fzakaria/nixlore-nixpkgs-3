From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some packages downgrade when using `--upgrade`
Date: Thu, 17 Sep 2015 07:54:51 +0000
Message-ID: <9758.c140995723@nixpkgs.nixlore.dev>
In-Reply-To: <9758@nixpkgs.nixlore.dev>
References: <9758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9758#issuecomment-140995723
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems a bug in `nix-env`. Not even `--leq` helps. I believe this didn't happen, not long ago.
