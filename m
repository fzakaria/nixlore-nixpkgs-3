From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't compile go project with cgo
Date: Wed, 02 Jan 2019 03:18:33 +0000
Message-ID: <52706.c450781030@nixpkgs.nixlore.dev>
In-Reply-To: <52706@nixpkgs.nixlore.dev>
References: <52706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52706#issuecomment-450781030
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know the scope of the issue (I don't remember having encountered it) and whether we can/should fix it, but you can probably work around it by running `go build` or `go install` with `-pkgdir /tmp` (or any other writable directory).
