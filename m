From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create NixTeX
Date: Tue, 15 Sep 2015 17:47:41 +0000
Message-ID: <287.c140479821@nixpkgs.nixlore.dev>
In-Reply-To: <287@nixpkgs.nixlore.dev>
References: <287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287#issuecomment-140479821
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that it should never run `mktexfmt` with parameters like `.latex-wrapped.fmt`, and I've never seen it do so. This is empty, right?

```
$ ls -lA /nix/store/ash5lc6xvrj0gqb5snd9yw714ri984l5-texlive-combined-2015/bin/.*
```
