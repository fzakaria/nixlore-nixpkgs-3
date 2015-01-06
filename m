From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mavericks cannot bootstrap due to missing curl dependencies
Date: Tue, 06 Jan 2015 15:54:10 +0000
Message-ID: <5606.c68883493@nixpkgs.nixlore.dev>
In-Reply-To: <5606@nixpkgs.nixlore.dev>
References: <5606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5606#issuecomment-68883493
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The underlying error is:

```
dyld: Library not loaded: libz.so.1.2.8
  Referenced from: /private/var/folders/sq/906k53jd3w7cd5rf9fpc0g_00000gn/T/nix-build-curl-7.39.0.dr
v-0/curl-7.39.0/./conftest
  Reason: image not found
```
