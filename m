From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-prefetch-url: URLs containing special characters are not supported
Date: Fri, 18 Sep 2015 19:12:37 +0000
Message-ID: <6165.c141539802@nixpkgs.nixlore.dev>
In-Reply-To: <6165@nixpkgs.nixlore.dev>
References: <6165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6165#issuecomment-141539802
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You just assumed that. The hash of the output is truncated sha256 of the **content** of the file in base32. (By default; other hash algorithms are also supported.)
