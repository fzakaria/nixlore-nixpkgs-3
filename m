From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: avoid xorg build dependency
Date: Wed, 27 Feb 2019 22:59:45 +0000
Message-ID: <56066.c468065402@nixpkgs.nixlore.dev>
In-Reply-To: <56066@nixpkgs.nixlore.dev>
References: <56066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56066#issuecomment-468065402
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes,  freeing lndir of these minimal x11 build deps would be a great thing. Definitely nicer than replacing each occurence of lndir in nixpkgs with a bunch of bash code.
