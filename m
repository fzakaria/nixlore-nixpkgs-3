From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bringing up aarch64 target
Date: Mon, 07 Mar 2016 07:42:29 +0000
Message-ID: <13042.c193139187@nixpkgs.nixlore.dev>
In-Reply-To: <13042@nixpkgs.nixlore.dev>
References: <13042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13042#issuecomment-193139187
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

only other hard requirement, is that the kernel allow aarch64 binaries, but nix and the rest of the userland could be 32bit, "--argstr system aarch64-linux" will force nix-build to do everything in 64bit mode
