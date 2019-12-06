From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go: do not replace path to zoneinfo.zip and mime.types
Date: Fri, 06 Dec 2019 11:19:24 +0000
Message-ID: <75013.c562535143@nixpkgs.nixlore.dev>
In-Reply-To: <75013@nixpkgs.nixlore.dev>
References: <75013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75013#issuecomment-562535143
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `-f` parameter should point to the git repository you used to make the pull request from: 

```console
$ git clone https://github.com/fmpwizard/nixpkgs
$ cd nixpkgs
$nixpkgs> git checkout issue_54603
$nixpkgs> nix-env -i go -f .
```
