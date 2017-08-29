From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang doesn't provide symlink from gcc to clang
Date: Tue, 29 Aug 2017 19:28:02 +0000
Message-ID: <28647.c325772106@nixpkgs.nixlore.dev>
In-Reply-To: <28647@nixpkgs.nixlore.dev>
References: <28647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28647#issuecomment-325772106
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cool, thanks 😄 we could also have a `fakeGcc` derivation for clang platforms for folks who really need something that pretends to be `gcc`, but it would boil down to a symlink in a bin folder  😁
