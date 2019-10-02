From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.keyring: 19.1.0 -> 19.2.0
Date: Wed, 02 Oct 2019 02:31:41 +0000
Message-ID: <69676.c537309348@nixpkgs.nixlore.dev>
In-Reply-To: <69676@nixpkgs.nixlore.dev>
References: <69676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69676#issuecomment-537309348
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seeing as this fixes a broken build and `nix-review` passes, im going to merge

```
 package are marked as broken and were skipped:
backintime backintime-qt4

21 package were build:
aws-google-auth backintime-common bonfire coursera-dl gajim i3pystatus jira-cli jrnl ledger-autosync maestral maestral-gui nagstamon pgcli python37Packages.astroquery python37Packages.browser-cookie3 python37Packages.bugwarrior python37Packages.keyring python37Packages.keyrings-alt python37Packages.ofxclient spyder urlwatch
```
