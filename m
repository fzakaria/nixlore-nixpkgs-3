From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: building python3Packages.protobuf3_2 on OS X fails due to string include
Date: Wed, 21 Jun 2017 21:56:43 +0000
Message-ID: <26531.c310216714@nixpkgs.nixlore.dev>
In-Reply-To: <26531@nixpkgs.nixlore.dev>
References: <26531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26531#issuecomment-310216714
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any reason we can't just change https://github.com/python/cpython/blob/master/Lib/distutils/unixccompiler.py#L58 to use `c++`? Seems like it would work on Linux just fine, and fix a bunch of other stuff.
