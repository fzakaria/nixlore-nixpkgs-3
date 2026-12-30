From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upsies: 2026.10.14 -> 2026.11.30
Date: Wed, 30 Dec 2026 00:57:30 +0000
Message-ID: <600663.c8205440310@nixpkgs.nixlore.dev>
In-Reply-To: <600663@nixpkgs.nixlore.dev>
References: <600663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600663#issuecomment-8205440310
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They were linked in that comment, and they are puzzling! I cannot reproduce the error on Linux, but can reproduce this error on Darwin:

```
  error: hash mismatch in fixed-output derivation '/nix/store/6as15fmxxphx01cajxw9116rjkdmqkfl-source.drv':
           specified: sha256-QD865eeBCqqD5tbpjXozpQ9FoUg70K3pwRwXLMvYE4Q=
              got:    sha256-0k8RHfBrCzy4TPP5bTojtrUiq7WADJW0guRKKtefHFM=
```
