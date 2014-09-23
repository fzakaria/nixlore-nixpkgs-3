From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-hakyll: allow building hakyll with GHC 7.6.3
Date: Tue, 23 Sep 2014 17:12:52 +0000
Message-ID: <3639.c56555165@nixpkgs.nixlore.dev>
In-Reply-To: <3639@nixpkgs.nixlore.dev>
References: <3639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3639#issuecomment-56555165
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti How did you get `hakyll` to build?  After stubbing out the incorrect import of `utillinux` on `darwin`, I then get:

```
Configuring hakyll-4.5.5.0...
Setup: At least the following dependencies are missing:
network ==2.6.*, pandoc-citeproc ==0.4.*
```
