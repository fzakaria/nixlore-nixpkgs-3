From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-manpages fails to build on master
Date: Wed, 18 Apr 2018 02:08:55 +0000
Message-ID: <39090.c382223326@nixpkgs.nixlore.dev>
In-Reply-To: <39090@nixpkgs.nixlore.dev>
References: <39090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39090#issuecomment-382223326
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer with what you merged I get:

```
/nix/store/a0xw6gv022ihfgfy2ww417dvwy7fdcd3-docbook-xsl-ns-1.79.1/xml/xsl/docbook/lib/lib.xsl:18: parser error : Attribute exclude-result-prefixes redefined
                version="1.0">
```

Which is why I removed that attribute from the patch.
