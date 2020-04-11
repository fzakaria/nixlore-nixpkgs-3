From: "tsaeger" <tsaeger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skim: fix vim-plugin output
Date: Sat, 11 Apr 2020 15:49:35 +0000
Message-ID: <83915.c612451222@nixpkgs.nixlore.dev>
In-Reply-To: <83915@nixpkgs.nixlore.dev>
References: <83915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83915#issuecomment-612451222
X-GitHub-Login: tsaeger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thinking I might re-rework this.  Keep the "vim" outputs path in "skim".
Keep vimPlugins.skim and just merely add vimPlugins.skim-vim.
