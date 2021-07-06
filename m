From: "nova-nowiz" <nova-nowiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pdf-tools doesn't build epdfinfo binary
Date: Tue, 06 Jul 2021 09:46:56 +0000
Message-ID: <33296.c874619897@nixpkgs.nixlore.dev>
In-Reply-To: <33296@nixpkgs.nixlore.dev>
References: <33296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33296#issuecomment-874619897
X-GitHub-Login: nova-nowiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It didn't resolve the issue.
I installed it by hand: https://github.com/politza/pdf-tools/issues/647
I'm pretty sure everything is installed, however, the variable in emacs is probably not pointing to the correct location.
Thus it doesn't detect the program.
@adisbladis Is it possible to know where `pdf-tool` is installed? Is it packaged with emacs or otherwise?
