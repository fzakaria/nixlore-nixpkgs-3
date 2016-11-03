From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php: include opcache module
Date: Thu, 03 Nov 2016 00:48:44 +0000
Message-ID: <13105.c258042268@nixpkgs.nixlore.dev>
In-Reply-To: <13105@nixpkgs.nixlore.dev>
References: <13105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13105#issuecomment-258042268
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

what's the progress on this? in my experiments with php56 opcache is builtin, just have to

```
      zend_extension=${php}/lib/php/extensions/opcache.so
      opcache.validate_timestamps = 0
```
