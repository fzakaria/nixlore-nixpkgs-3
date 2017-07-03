From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: Add optional Tesseract support
Date: Mon, 03 Jul 2017 00:27:16 +0000
Message-ID: <27011.c312526207@nixpkgs.nixlore.dev>
In-Reply-To: <27011@nixpkgs.nixlore.dev>
References: <27011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27011#issuecomment-312526207
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One way of enabling the contrib modules if `enableTesseract` is true is replacing all occurrences of `enableContrib` in the body with `buildContrib` defined as `enableContrib || enableTesseract`.
