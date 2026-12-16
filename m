From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Numba: no cuda support detected?
Date: Wed, 16 Dec 2026 17:50:28 +0000
Message-ID: <365262.c7780326452@nixpkgs.nixlore.dev>
In-Reply-To: <365262@nixpkgs.nixlore.dev>
References: <365262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365262#issuecomment-7780326452
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think [this commit](https://github.com/NixOS/nixpkgs/commit/ae55d117806227628a8dedcccebd113d83fff6f4) fixed this and didn't tag it?

#603304 · `python3Packages.numbaWithCuda` · Numba 0.67.0 · Colab Tesla T4 · driver 580.82.07 · `LD_LIBRARY_PATH` · CUDA 13.5

```text
cuda.is_available(): True
libs.test(): True
```

Assisted-by: OpenAI Codex (GPT-6.3-astra) · Nix · Python · Google Colab CLI
