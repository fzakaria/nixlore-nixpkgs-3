From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] asciidoctor: include the asciidoctor-epub3 gem
Date: Thu, 04 Jul 2019 14:09:44 +0000
Message-ID: <64298.c508495843@nixpkgs.nixlore.dev>
In-Reply-To: <64298@nixpkgs.nixlore.dev>
References: <64298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64298#issuecomment-508495843
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I wrapped the executable and that works nicely. I've put something in so `epubcheck` and `kindlegen` are optional, with `kindlegen` being off by default due to being unfree. But if there's a more standard way, happy to use that.
