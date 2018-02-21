From: "nicflores" <nicflores@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchurl fails to download from a redirected url
Date: Wed, 21 Feb 2018 00:12:44 +0000
Message-ID: <35253.c367167319@nixpkgs.nixlore.dev>
In-Reply-To: <35253@nixpkgs.nixlore.dev>
References: <35253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35253#issuecomment-367167319
X-GitHub-Login: nicflores
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes my issue:

```
curlOpts = ["-L" "-H" "Accept:application/octet-stream"];
```
