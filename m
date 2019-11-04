From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git is at 2.23.0 but `git --version` says 2.16.2 ?
Date: Mon, 04 Nov 2019 07:22:50 +0000
Message-ID: <72764.c549244816@nixpkgs.nixlore.dev>
In-Reply-To: <72764@nixpkgs.nixlore.dev>
References: <72764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72764#issuecomment-549244816
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[cole@xeep:~/code/nixcfg]$ /run/current-system/sw/bin/git --version
git version 2.23.0
```

What is causing nix/profiles/default to be preferred? Where is that even coming from? I don't use any channels and don't have NIX_PATH defined.
