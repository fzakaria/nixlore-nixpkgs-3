From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc fails to build on OS X
Date: Sun, 31 Jul 2016 21:47:37 +0000
Message-ID: <16806.c236458720@nixpkgs.nixlore.dev>
In-Reply-To: <16806@nixpkgs.nixlore.dev>
References: <16806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16806#issuecomment-236458720
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me it fails trying to do some odd variable name substitution in setup.sh: 

```
building path(s) ‘/nix/store/bix7wn2c1cy4bmcpm6558cac7z10z5dh-gcc-wrapper-6.1.0’
WARNING: substitution variables should be valid bash names,
  "ccLDFlags+" isn't and therefore was skipped; it might be caused
  by multi-line phases in variables - see #14907 for details.
WARNING: substitution variables should be valid bash names,
  "ccCFlags+" isn't and therefore was skipped; it might be caused
  by multi-line phases in variables - see #14907 for details.
...
```

See: https://github.com/NixOS/nixpkgs/pull/14907
