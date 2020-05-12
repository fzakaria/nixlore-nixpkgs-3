From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.dropbox: 9.5.0 -> 10.1.1
Date: Tue, 12 May 2020 18:42:03 +0000
Message-ID: <87315.r410322465@nixpkgs.nixlore.dev>
In-Reply-To: <87315@nixpkgs.nixlore.dev>
References: <87315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87315#pullrequestreview-410322465
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

causes regression in meastral

```
https://github.com/NixOS/nixpkgs/pull/87315
2 packages failed to build:
maestral maestral-gui

4 packages built:
gitAndTools.git-annex-remote-dbx python27Packages.dropbox python37Packages.dropbox python38Packages.dropbox
```
