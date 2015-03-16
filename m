From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-prefetch-url fails to fetch local file (1.5G)
Date: Mon, 16 Mar 2015 16:21:06 +0000
Message-ID: <6828.c81772054@nixpkgs.nixlore.dev>
In-Reply-To: <6828@nixpkgs.nixlore.dev>
References: <6828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6828#issuecomment-81772054
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, yes: that way we would avoid the double copying, too.
