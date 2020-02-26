From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sentencepiece: split into multiple outputs, optional gperftools
Date: Wed, 26 Feb 2020 11:56:31 +0000
Message-ID: <81029.c591389509@nixpkgs.nixlore.dev>
In-Reply-To: <81029@nixpkgs.nixlore.dev>
References: <81029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81029#issuecomment-591389509
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not explicitly select the output you want in `buildInputs`?

Do you mean changing

```nix
buildInputs = [ sentencepiece ];
```

to

```nix
buildInputs = [ sentencepiece.dev ];
```

in the Python derivation? Don't they result in the same derivation?
