From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3blocks: 1.4 -> unstable-2019-02-07
Date: Sun, 07 Apr 2019 11:29:13 +0000
Message-ID: <59099.r223578214@nixpkgs.nixlore.dev>
In-Reply-To: <59099@nixpkgs.nixlore.dev>
References: <59099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59099#pullrequestreview-223578214
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I did:

```
git fetch https://github.com/ilikeavocadoes/nixpkgs i3blocks
git checkout FETCH_HEAD
nix-build -A i3blocks
```

And it worked.

Reviewed-by: matthiasbeyer <matthiasbeyer@users.noreply.github.com>
