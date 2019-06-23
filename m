From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] asciidoctor: add rouge to dependencies
Date: Sun, 23 Jun 2019 15:31:22 +0000
Message-ID: <63689.c504762324@nixpkgs.nixlore.dev>
In-Reply-To: <63689@nixpkgs.nixlore.dev>
References: <63689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63689#issuecomment-504762324
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like that README is added (I've had this chicken-and-egg problem with `gemset.nix`). However I think it is enough to do:

```
$ nix-shell -p bundix --run 'bundix'
```
to rebuild `gemset.nix`.

Also, why should we add `rouge`?  There already is 'coderay', 'pygments.rb'. Which benefits has `rouge` compared to those?
