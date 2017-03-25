From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: asciidoctor-pdf not accessible
Date: Sat, 25 Mar 2017 06:25:06 +0000
Message-ID: <24293.c289192404@nixpkgs.nixlore.dev>
In-Reply-To: <24293@nixpkgs.nixlore.dev>
References: <24293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24293#issuecomment-289192404
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`asciidoctor -r asciidoctor-pdf -b pdf <AsciiDoc file>` works for me
in `nix-shell -p asciidoctor`, though I don't know whether it's
supposed not to need the `-r asciidoctor-pdf`.
