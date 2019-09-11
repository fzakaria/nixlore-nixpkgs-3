From: "justinlovinger" <justinlovinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.deoplete-dictionary: init at 2019-04-16
Date: Wed, 11 Sep 2019 03:51:10 +0000
Message-ID: <68464.c530208108@nixpkgs.nixlore.dev>
In-Reply-To: <68464@nixpkgs.nixlore.dev>
References: <68464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68464#issuecomment-530208108
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This actually does an update as well, but thats alright.

I was following [the official instructions](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/vim.section.md#adding-new-plugins-to-nixpkgs), which say to create a commit with an update before adding a new plugin.

> please split the addition of the plugin and the update into two commits (via git add -p for isntance)

The update and the addition are separate commits, with commit messages following [the official instructions](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/vim.section.md#adding-new-plugins-to-nixpkgs).
