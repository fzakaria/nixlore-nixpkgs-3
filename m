From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pygmentex: add tlType attribute; install latex style and demo
Date: Wed, 20 Feb 2019 11:59:41 +0000
Message-ID: <56063.c465545609@nixpkgs.nixlore.dev>
In-Reply-To: <56063@nixpkgs.nixlore.dev>
References: <56063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56063#issuecomment-465545609
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps you need to set `tlType = "bin"` for this

With `tlType = "bin"` the script is installed into the `bin` dir of the texlive combined output, fixing the issue.

But in this case the style file `pygmentex.sty` and the documentation are not installed into the texlive combined output (why?), which is a big issue.
