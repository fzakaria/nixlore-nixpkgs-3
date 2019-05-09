From: "mi-skam" <mi-skam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ms-python.python vscode extension stuck on "Installing" forever
Date: Thu, 09 May 2019 13:03:11 +0000
Message-ID: <46129.c490894820@nixpkgs.nixlore.dev>
In-Reply-To: <46129@nixpkgs.nixlore.dev>
References: <46129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46129#issuecomment-490894820
X-GitHub-Login: mi-skam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Problem still exists as the extension tries to extract `Python-Language-Server-linux-x64.*.nupkg` into `/nix/store/*-vscode-*extensions/share/vscode/extensions/ms-python.python/language` path, which is of course not possible. Guess there is something off with the extension itself
