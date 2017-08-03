From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Coq update
Date: Thu, 03 Aug 2017 22:17:10 +0000
Message-ID: <27918.c320105003@nixpkgs.nixlore.dev>
In-Reply-To: <27918@nixpkgs.nixlore.dev>
References: <27918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27918#issuecomment-320105003
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this cannot be merged as-is because it breaks CompCert:

```
Testing Coq... version 8.6.1 -- UNSUPPORTED
Error: CompCert requires Coq version 8.6.
```

This is fixed in CompCert's master branch though: https://github.com/AbsInt/CompCert/commit/5547231519be37243ad0cb5f1a320547052c5775
