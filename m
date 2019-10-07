From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs: providing ImageMagick support
Date: Mon, 07 Oct 2019 14:32:16 +0000
Message-ID: <70631.c539040873@nixpkgs.nixlore.dev>
In-Reply-To: <70631@nixpkgs.nixlore.dev>
References: <70631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70631#issuecomment-539040873
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I probably just wanted to analyze myself and hear the thoughts on this.

Probably I would just transform this issue into Emacs linkage issue.

Probably the right thing is to grow the Emacs closure if `--with-imagemagic`, but it a `default` case, and `imagemagic` closure is `630 Mb`.
