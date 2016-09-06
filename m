From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ledger-web: do not make our own wrapper
Date: Tue, 06 Sep 2016 21:44:52 +0000
Message-ID: <18349.c245105933@nixpkgs.nixlore.dev>
In-Reply-To: <18349@nixpkgs.nixlore.dev>
References: <18349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18349#issuecomment-245105933
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg Nice! Is this line still necessary?

``` bash
cp --no-preserve=mode -r lib $out
```
