From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] asciidoctor: include the asciidoctor-epub3 gem
Date: Thu, 04 Jul 2019 12:40:44 +0000
Message-ID: <64298.c508468584@nixpkgs.nixlore.dev>
In-Reply-To: <64298@nixpkgs.nixlore.dev>
References: <64298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64298#issuecomment-508468584
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also I've realised that I may want to include the `epubcheck` and `kindlegen` gems, since they don't seem to be properly included by default. Some bundler fanciness in the asciidoctor Gemfile. Investigating....
