From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rosie init at unstable 2020-01-11
Date: Wed, 22 Jan 2020 16:43:40 +0000
Message-ID: <77777.c577276289@nixpkgs.nixlore.dev>
In-Reply-To: <77777@nixpkgs.nixlore.dev>
References: <77777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77777#issuecomment-577276289
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A small niggle is the emacs & vim syntax highlight files. The neovim works, no idea about vanilla vim, emacs works if you do `(require 'rpl-mode)`, but not otherwise despite it having `;;;###autoload` cookies.
