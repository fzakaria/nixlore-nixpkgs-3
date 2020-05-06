From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix man pages in i3-gaps
Date: Wed, 06 May 2020 07:08:21 +0000
Message-ID: <86294.r406350119@nixpkgs.nixlore.dev>
In-Reply-To: <86294@nixpkgs.nixlore.dev>
References: <86294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86294#pullrequestreview-406350119
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff LGTM. In the `nixpkgs-review` shell, `ls results/i3-gaps/share/man/man1` shows all files are `*.1.gz`, whereas before this fix, they are `*.man.gz`.

```
https://github.com/NixOS/nixpkgs/pull/86294
10 packages built:
i3 i3-gaps i3-layout-manager i3-wk-switch polybarFull python37Packages.i3ipc python37Packages.py3sta
tus python38Packages.i3ipc python38Packages.py3status raiseorlaunch
```

Reviewed-by: cole-h <cole-h@users.noreply.github.com>
