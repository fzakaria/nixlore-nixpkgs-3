From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] asciidoctor: include the asciidoctor-epub3 gem
Date: Thu, 04 Jul 2019 12:56:12 +0000
Message-ID: <64298.c508473099@nixpkgs.nixlore.dev>
In-Reply-To: <64298@nixpkgs.nixlore.dev>
References: <64298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64298#issuecomment-508473099
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Comments addressed.

I've opted not to include the `epubcheck` and `kindlegen` dependencies. They're a bit dodgy, e.g. kindlegen just curls the binary from the internet and provides it. Even better, the paths to the epubcheck and kindlegen tools can just be given by environment variables, so there's no need to use the dodgy gems.
