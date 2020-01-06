From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vim-plugins: turn filetype and syntax before sourcing the plugins
Date: Mon, 06 Jan 2020 23:15:29 +0000
Message-ID: <77143.c571357491@nixpkgs.nixlore.dev>
In-Reply-To: <77143@nixpkgs.nixlore.dev>
References: <77143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77143#issuecomment-571357491
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's possible that you're going to get into a tangle here: some plugin managers have the opposite requirement. Eg pathogen asks you to turn `filetype on` after doing its thing and vundle explicitly asks you to set `filetype off` first...
> 
> Good luck!

Ah, thank you for pointing that out @dimbleby. I removed vundle and neobundle since they're not actually implemented and will probably include the settings directly with the plugin implementation for this to work correctly.
