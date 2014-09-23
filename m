From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-hakyll: allow building hakyll with GHC 7.6.3
Date: Tue, 23 Sep 2014 17:13:42 +0000
Message-ID: <3639.c56555280@nixpkgs.nixlore.dev>
In-Reply-To: <3639@nixpkgs.nixlore.dev>
References: <3639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3639#issuecomment-56555280
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That was attempting to build with 7.8.3.  If I try to build with 7.6.3 I get:

```
Setup: At least the following dependencies are missing:
binary ==0.7.*, network ==2.6.*, pandoc-citeproc ==0.4.*
```
