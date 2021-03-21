From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.vim-go: set g:go_bin_path to work with pure nix-shell
Date: Sun, 21 Mar 2021 18:21:30 +0000
Message-ID: <86626.c803636179@nixpkgs.nixlore.dev>
In-Reply-To: <86626@nixpkgs.nixlore.dev>
References: <86626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86626#issuecomment-803636179
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not sure this is the right approach and the patch probably breaks often.

I'm concerned the same. I intend to go back upstream with a different less-intrusive patch to allow it to be pure. If it was not accepted and we care about its purity then I don't see another approach :|
