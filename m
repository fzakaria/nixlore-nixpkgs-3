From: "j-hao" <j-hao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs|emacs25pre: Check AT_FDCWD is not defined before define it
Date: Fri, 03 Jun 2016 14:16:01 +0000
Message-ID: <15940.c223590490@nixpkgs.nixlore.dev>
In-Reply-To: <15940@nixpkgs.nixlore.dev>
References: <15940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15940#issuecomment-223590490
X-GitHub-Login: j-hao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They are used here: https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/emacs-24/default.nix#L36 and here: https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/emacs-25/default.nix#L36
