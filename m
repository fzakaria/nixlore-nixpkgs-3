From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sage: crash on some instructions involving openblas
Date: Sat, 03 Mar 2018 21:08:05 +0000
Message-ID: <36235.c370179930@nixpkgs.nixlore.dev>
In-Reply-To: <36235@nixpkgs.nixlore.dev>
References: <36235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36235#issuecomment-370179930
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be fixed by exporting `SAGE_FAT_BINARY = yes` (see https://doc.sagemath.org/html/en/installation/source.html).

I'm not quite ready to give up (even though it would probably be the healthier choice :grin:). I'm actually currently experimenting with doing it the "right way" and replacing the sage buildsytem with nix (with a mix of sage and system dependencies).
