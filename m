From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix-prefetch-hg command does not work on darwin
Date: Thu, 04 Jun 2015 16:27:22 +0000
Message-ID: <8174.c108957276@nixpkgs.nixlore.dev>
In-Reply-To: <8174@nixpkgs.nixlore.dev>
References: <8174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8174#issuecomment-108957276
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i guess you can override web.certs in hgrc file like explained here:

```
https://mercurial.selenic.com/wiki/CACertificates
```

but it would be nice to provide some default that "just" works like we did for
git via GIT_SSL_CAINFO.

anybody has any idea how this works in marcurial?

## 

Rok Garbas - http://www.garbas.si
