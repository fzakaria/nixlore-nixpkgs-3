From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] asciidoctor: include the asciidoctor-epub3 gem
Date: Thu, 04 Jul 2019 12:22:23 +0000
Message-ID: <64298.rc300374475@nixpkgs.nixlore.dev>
In-Reply-To: <64298.patch.5f0c43dea417@nixpkgs.nixlore.dev>
References: <64298@nixpkgs.nixlore.dev> <64298.patch.5f0c43dea417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64298#discussion_r300374475
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/asciidoctor/update.sh b/pkgs/tools/typesetting/asciidoctor/update.sh
> @@ -1,6 +1,6 @@
>  #!/usr/bin/env bash
> -rm gemset.nix Gemfile.lock

If we do this before building the shell then we can't build the shell!
