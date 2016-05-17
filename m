From: "boobiesinc" <boobiesinc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cache.nixos.org sometimes unreachable
Date: Tue, 17 May 2016 03:15:04 +0000
Message-ID: <14874.c219609108@nixpkgs.nixlore.dev>
In-Reply-To: <14874@nixpkgs.nixlore.dev>
References: <14874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14874#issuecomment-219609108
X-GitHub-Login: boobiesinc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This happens at the beginning with `nixos-install` but is ignored, I wonder if I'm missing something though:

```
download-from-binary-cache.pl: could not download  `httos://cache.nixos.org/nix-cache-info` (Curl error 77)
```

Which [apparently means](https://curl.haxx.se/libcurl/c/libcurl-errors.html):

> CURLE_SSL_CACERT_BADFILE (77)
> Problem with reading the SSL CA cert (path? access rights?)

![virtualbox_nixos2_17_05_2016_06_10_40](https://cloud.githubusercontent.com/assets/19384416/15310223/9ed45d94-1bf6-11e6-8f6a-cf67c8834d49.png)
