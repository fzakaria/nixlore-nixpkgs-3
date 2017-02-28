From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-prefetch-url: URLs containing special characters are not supported
Date: Tue, 28 Feb 2017 22:09:53 +0000
Message-ID: <6165.c283177255@nixpkgs.nixlore.dev>
In-Reply-To: <6165@nixpkgs.nixlore.dev>
References: <6165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6165#issuecomment-283177255
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fetchurl` had the optional `name` parameter before, but `nix-prefetch-url` knows nothing about the expression you want to use.
