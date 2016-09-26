From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Removing generated Emacs packages
Date: Mon, 26 Sep 2016 06:00:25 +0000
Message-ID: <18934.c249485663@nixpkgs.nixlore.dev>
In-Reply-To: <18934@nixpkgs.nixlore.dev>
References: <18934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18934#issuecomment-249485663
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One disadvantage of Emacs' builtin package management is that it cannot install packages that have components written in languages other than elisp, i.e. one cannot install structured-haskell-mode this way because it depends on an executable that is written in Haskell and Emacs does not know how to compile it.
