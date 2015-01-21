From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document `allowUnfreePredicate` in NixPkgs manual
Date: Wed, 21 Jan 2015 21:00:16 +0000
Message-ID: <4389.c70920501@nixpkgs.nixlore.dev>
In-Reply-To: <4389@nixpkgs.nixlore.dev>
References: <4389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4389#issuecomment-70920501
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Really? There is no documentation about the `allowUnfree` feature at all in there... I think it belongs to the documentation of this feature, so it should be placed near that, right?

Actually there is no documentation in `./doc` about `allowUnfree`:

``` bash
$ grep -rni allowUnfree ./doc/
$
```
