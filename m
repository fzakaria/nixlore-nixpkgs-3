From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodejs missing icu- internalization
Date: Sun, 02 Jun 2019 00:18:37 +0000
Message-ID: <62365.c497987609@nixpkgs.nixlore.dev>
In-Reply-To: <62365@nixpkgs.nixlore.dev>
References: <62365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62365#issuecomment-497987609
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you try out this pr:

https://github.com/NixOS/nixpkgs/pull/62447

?

It looks to use icu correctly:

```
January
enero
```

(but this is on macOS)
