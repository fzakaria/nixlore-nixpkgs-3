From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TexLive: xindy is not available
Date: Mon, 13 Jun 2016 19:18:04 +0000
Message-ID: <16207.c225680287@nixpkgs.nixlore.dev>
In-Reply-To: <16207@nixpkgs.nixlore.dev>
References: <16207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16207#issuecomment-225680287
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> P.S. [...]

Yes, github provides an easy way, as many URLs can be used with ".diff" or ".patch" suffix:

```
$ curl https://github.com/NixOS/nixpkgs/commit/97325d7814.patch | git am
```
