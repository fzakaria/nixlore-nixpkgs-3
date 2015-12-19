From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dropbox fails to start
Date: Sat, 19 Dec 2015 17:07:06 +0000
Message-ID: <11728.c166004434@nixpkgs.nixlore.dev>
In-Reply-To: <11728@nixpkgs.nixlore.dev>
References: <11728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11728#issuecomment-166004434
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@phunehehe I've updated the dropbox wrapper, to add libGL to the path.
stable: https://github.com/NixOS/nixpkgs/pull/11836
master: https://github.com/NixOS/nixpkgs/pull/11835
