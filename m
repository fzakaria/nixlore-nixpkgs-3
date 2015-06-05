From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc has a hidden run-time dependency on binutils
Date: Fri, 05 Jun 2015 16:11:02 +0000
Message-ID: <8192.c109344994@nixpkgs.nixlore.dev>
In-Reply-To: <8192@nixpkgs.nixlore.dev>
References: <8192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8192#issuecomment-109344994
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume it's just using tools from binutils based on `$PATH`? That seems easily fixable, if so, and seems better than documenting it :smile:
