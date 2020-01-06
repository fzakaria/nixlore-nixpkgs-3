From: "dimbleby" <dimbleby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vim-plugins: turn filetype and syntax before sourcing the plugins
Date: Mon, 06 Jan 2020 23:07:11 +0000
Message-ID: <77143.c571355314@nixpkgs.nixlore.dev>
In-Reply-To: <77143@nixpkgs.nixlore.dev>
References: <77143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77143#issuecomment-571355314
X-GitHub-Login: dimbleby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's possible that you're going to get into a tangle here: some plugin managers have the opposite requirement.  Eg pathogen asks you to turn `filetype on` after doing its thing and vundle explicitly asks you to set `filetype off` first...

Good luck!
