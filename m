From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Force instaling binary packages only
Date: Sun, 09 Feb 2020 00:42:54 +0000
Message-ID: <79483.c583791972@nixpkgs.nixlore.dev>
In-Reply-To: <79483@nixpkgs.nixlore.dev>
References: <79483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79483#issuecomment-583791972
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You do this by adding some extra flag to nix commands

```
nix-build ... --builders '' --max-jobs 0
```
