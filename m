From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs package recipes given wrong names
Date: Sat, 21 Jul 2018 15:14:02 +0000
Message-ID: <43893.c406803026@nixpkgs.nixlore.dev>
In-Reply-To: <43893@nixpkgs.nixlore.dev>
References: <43893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43893#issuecomment-406803026
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, the error about missing Git is a package that has started searching for Git during its build, like [magit now does](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/emacs-modes/melpa-packages.nix#L133).
