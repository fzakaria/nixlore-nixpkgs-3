From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vdr: fix overrideAttrs
Date: Sun, 07 Apr 2019 11:33:30 +0000
Message-ID: <59083.r223578372@nixpkgs.nixlore.dev>
In-Reply-To: <59083@nixpkgs.nixlore.dev>
References: <59083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59083#pullrequestreview-223578372
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

What I did:

```
git fetch https://github.com/ck3d/nixpkgs vdr-fix-overrideAttrs
git checkout FETCH_HEAD
nix-build -A vdr
```

And it worked.

Reviewed-by: matthiasbeyer <matthiasbeyer@users.noreply.github.com>
