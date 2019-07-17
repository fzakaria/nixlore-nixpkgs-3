From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] asciidoctor: include the asciidoctor-epub3 gem
Date: Wed, 17 Jul 2019 09:36:32 +0000
Message-ID: <64298.c512180540@nixpkgs.nixlore.dev>
In-Reply-To: <64298@nixpkgs.nixlore.dev>
References: <64298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64298#issuecomment-512180540
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I'd assumed that Java would be an unproblematic package! I also didn't know the default configuration depended on this (why? the manual?).

I think disabling epubcheck would be fine. Alternatively, we could override it to disable epubcheck at the use site which is problematic, e.g. where the manual uses it if that's the problem.
