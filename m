From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Agda and Idris fail to build due to zlib version change
Date: Sun, 10 Jan 2016 17:30:40 +0000
Message-ID: <12254.c170373064@nixpkgs.nixlore.dev>
In-Reply-To: <12254@nixpkgs.nixlore.dev>
References: <12254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12254#issuecomment-170373064
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, I don't know much about Idris, but Agda has some conditional logic in its Cabal file that selects the appropriate zlib version based on the compiler you're using. So that might be something to look into: are you building these packages with GHC 7.10.3?
