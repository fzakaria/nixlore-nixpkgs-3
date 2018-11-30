From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdb does not work on macOS Mojave
Date: Fri, 30 Nov 2018 19:51:08 +0000
Message-ID: <51293.c443319593@nixpkgs.nixlore.dev>
In-Reply-To: <51293@nixpkgs.nixlore.dev>
References: <51293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51293#issuecomment-443319593
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out that the patch cannot be applied to `gdb-8.1.1` (nor `gdb-8.2`), because it modifies files with the `binutils/` directory which is absent from the tarballs.
