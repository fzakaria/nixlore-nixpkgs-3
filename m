From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antora: 3.1.15 -> 3.2.3
Date: Sat, 02 Jan 2027 13:07:28 +0000
Message-ID: <600340.r6590173004@nixpkgs.nixlore.dev>
In-Reply-To: <600340@nixpkgs.nixlore.dev>
References: <600340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600340#pullrequestreview-6590173004
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. Tested with:

```
nix build github:NixOS/nixpkgs?ref=pull/600340/merge#antora{,-{ui-default,lunr-extension}}
```

@NixOS/nixpkgs-merge-bot merge

Reviewed-by: trueNAHO <trueNAHO@users.noreply.github.com>
