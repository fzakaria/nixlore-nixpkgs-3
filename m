From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GOROOT missing bin/go
Date: Mon, 10 Oct 2016 05:39:23 +0000
Message-ID: <16387.c252540668@nixpkgs.nixlore.dev>
In-Reply-To: <16387@nixpkgs.nixlore.dev>
References: <16387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16387#issuecomment-252540668
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is the reason of using `$out/share/go` instead of simple `$out`? If you look at binary package provided from golang.org it looks simple like that.
