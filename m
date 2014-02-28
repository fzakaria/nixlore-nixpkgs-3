From: "sjmackenzie" <sjmackenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: library dependency not found after removal of LD_LBRARY_PATH hack
Date: Fri, 28 Feb 2014 13:31:28 +0000
Message-ID: <1851.c36350384@nixpkgs.nixlore.dev>
In-Reply-To: <1851@nixpkgs.nixlore.dev>
References: <1851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1851#issuecomment-36350384
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `-DCMAKE_INSTALL_RPATH_USE_LINK_PATH=TRUE` as an argument to cmake solves it! 

Greatly appreciated!
