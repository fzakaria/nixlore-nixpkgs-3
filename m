From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] asciidoctor: Init at 1.5.4
Date: Wed, 04 May 2016 20:02:45 +0000
Message-ID: <15135.c216984749@nixpkgs.nixlore.dev>
In-Reply-To: <15135@nixpkgs.nixlore.dev>
References: <15135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15135#issuecomment-216984749
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't working for me, it can't find a mirror for `asciidoctor-latex`:

```
error: cannot download asciidoctor-latex-1.5.0.6.dev.gem from any mirror
builder for ‘/nix/store/0jfnhv9s40knjy07mab90sb2cl0z9dvn-asciidoctor-latex-1.5.0.6.dev.gem.drv’ failed with exit code 1
```

[The URL](https://rubygems.global.ssl.fastly.net/gems/asciidoctor-latex-1.5.0.6.dev.gem) returns a 404 as well.
