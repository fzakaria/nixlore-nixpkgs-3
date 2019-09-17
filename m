From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox/thunderbird: no applications are offered to open downloaded files
Date: Tue, 17 Sep 2019 18:04:41 +0000
Message-ID: <11355.c532335075@nixpkgs.nixlore.dev>
In-Reply-To: <11355@nixpkgs.nixlore.dev>
References: <11355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11355#issuecomment-532335075
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I thought I fixed this at least partially in https://github.com/NixOS/nixpkgs/pull/44866. There's definitely something non-standard going on in there since `xdg-open` does the right thing already.
