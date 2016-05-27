From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geth: add top-level package
Date: Fri, 27 May 2016 07:38:38 +0000
Message-ID: <15702.c222080849@nixpkgs.nixlore.dev>
In-Reply-To: <15702@nixpkgs.nixlore.dev>
References: <15702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15702#issuecomment-222080849
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On second thought, I'm about to make a package for the c++ ethereum implementation, so I think it will make more sense to have `ethereum.go` and `ethereum.cpp` and put the definitions into the `altcoins` directory.
