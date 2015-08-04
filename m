From: "michelk" <michelk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: regenerate CRAN and BIOC packages
Date: Tue, 04 Aug 2015 12:20:44 +0000
Message-ID: <9037.c127581600@nixpkgs.nixlore.dev>
In-Reply-To: <9037@nixpkgs.nixlore.dev>
References: <9037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9037#issuecomment-127581600
X-GitHub-Login: michelk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you check that the package set evaluates properly after those updates?

Yes, after updating, I ran 

```
nix-build test-evaluation.nix --dry-run
```
