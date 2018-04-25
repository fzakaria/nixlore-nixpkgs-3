From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch: add missing "patchShebangs configure"
Date: Wed, 25 Apr 2018 13:28:16 +0000
Message-ID: <39481.c384286210@nixpkgs.nixlore.dev>
In-Reply-To: <39481@nixpkgs.nixlore.dev>
References: <39481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39481#issuecomment-384286210
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to reproduce locally with a checkout of df29e697fde09363f7a2fbf6016986cd983f77b1, and a
```
nix-build -A notmuch -I nixpkgs=/path/to/checkout .
```

`Nix 2.0.1` here.
