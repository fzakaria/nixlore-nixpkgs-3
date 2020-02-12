From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.jellybeans-vim: init at 2019-06-22
Date: Wed, 12 Feb 2020 15:00:45 +0000
Message-ID: <79911.r357522241@nixpkgs.nixlore.dev>
In-Reply-To: <79911@nixpkgs.nixlore.dev>
References: <79911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79911#pullrequestreview-357522241
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To adhere to https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/vim.section.md#adding-new-plugins-to-nixpkgs, do you mind separating this into two commits?

```
vimPlugins: update
vimPlugins.jellybeans-vim: init at 2019-06-22
```

the update command should also contain the reordering of elements :)
