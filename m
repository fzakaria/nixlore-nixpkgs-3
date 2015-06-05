From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc has a hidden run-time dependency on binutils
Date: Fri, 05 Jun 2015 18:44:06 +0000
Message-ID: <8192.c109393530@nixpkgs.nixlore.dev>
In-Reply-To: <8192@nixpkgs.nixlore.dev>
References: <8192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8192#issuecomment-109393530
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I was expecting a (relatively minor) patch to be needed. Basically, tracking down where we use those tools and inserting hard references to store paths.
