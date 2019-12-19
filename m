From: "marcb" <marcb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ripgrep-all: Doesn't explicitly reference dependencies such as zip/unzip and tesseract
Date: Thu, 19 Dec 2019 01:44:02 +0000
Message-ID: <75735.c567292526@nixpkgs.nixlore.dev>
In-Reply-To: <75735@nixpkgs.nixlore.dev>
References: <75735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75735#issuecomment-567292526
X-GitHub-Login: marcb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you, @zaninime
> 
> @marcb , I'll create a PR, but it will be merged into the master branch. If you need this backported to NixOS Loris (19.09) let me know so I can request it in the PR.

I don't think it needs back porting… happy to wait.

> Do users of ripgrep-all expect all of its supported adapters to be available?

It might be related to the name of the package but my expectation was for _all_ to be supported due to its name ripgrep-all…
