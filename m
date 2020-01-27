From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.vim-instant-markdown: init at 2019-09-06
Date: Mon, 27 Jan 2020 22:07:27 +0000
Message-ID: <78579.r349009741@nixpkgs.nixlore.dev>
In-Reply-To: <78579@nixpkgs.nixlore.dev>
References: <78579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78579#pullrequestreview-349009741
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this looks like an addition of a node package, and usage of said package in a vim module. The commit history should look like:

```
nodePackages.instant-markdown-d: init at XXXXX
vimPlugins: update
vimPlugins.vim-instant-markdown: init at 2019-09-06
```
