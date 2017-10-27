From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dpkg: 1.18.24 -> 1.19.0.4
Date: Fri, 27 Oct 2017 12:18:46 +0000
Message-ID: <30854.r72486151@nixpkgs.nixlore.dev>
In-Reply-To: <30854@nixpkgs.nixlore.dev>
References: <30854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30854#pullrequestreview-72486151
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Some of the outputs need but can't find each other:

```bash
/nix/store/jazikx4cvas6xld7x3x4vvqpp9jf3nd7-dpkg-1.19.0.4
[nix] ~/nixpkgs pr-30854 λ ./result/bin/dpkg --status
dpkg: error: unable to execute dpkg-query (dpkg-query): No such file or directory
```
