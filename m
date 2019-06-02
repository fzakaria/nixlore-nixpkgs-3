From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualboxHeadless: Fix build
Date: Sun, 02 Jun 2019 09:44:29 +0000
Message-ID: <62393.c498015693@nixpkgs.nixlore.dev>
In-Reply-To: <62393@nixpkgs.nixlore.dev>
References: <62393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62393#issuecomment-498015693
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli: That's kind of interesting. I was simply going through the [most recent list of failed hydra builds](https://hydra.nixos.org/eval/1522829?filter=virtualbox&compare=1522819&full=#tabs-still-fail) and saw that [nixpkgs:trunk:virtualboxHeadless](https://hydra.nixos.org/build/94212809) was failing because of  a missing `<GL/gl.h>` header.
