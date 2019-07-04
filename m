From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] asciidoctor: include the asciidoctor-epub3 gem
Date: Thu, 04 Jul 2019 12:32:18 +0000
Message-ID: <64298.rc300378033@nixpkgs.nixlore.dev>
In-Reply-To: <64298.rc300374475@nixpkgs.nixlore.dev>
References: <64298@nixpkgs.nixlore.dev> <64298.rc300374475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64298#discussion_r300378033
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/asciidoctor/update.sh b/pkgs/tools/typesetting/asciidoctor/update.sh
> @@ -1,6 +1,6 @@
>  #!/usr/bin/env bash
> -rm gemset.nix Gemfile.lock

Agreed! The more general issue is that the updater script is depending on the project to be working. So as soon as it breaks it becomes harder to repair it.
