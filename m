From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: assemble all `fetchurlBoot` uses in overrides to `fetchurl`
Date: Mon, 12 Aug 2019 23:37:15 +0000
Message-ID: <56067.c520633223@nixpkgs.nixlore.dev>
In-Reply-To: <56067@nixpkgs.nixlore.dev>
References: <56067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56067#issuecomment-520633223
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, I meant

```diff
+      gssSupport = !stdenv.isDarwin && old.gssSupport;
```
