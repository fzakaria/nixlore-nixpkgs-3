From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rogcat: update hash
Date: Sat, 26 Dec 2026 20:26:08 +0000
Message-ID: <607282.r6516888884@nixpkgs.nixlore.dev>
In-Reply-To: <607282@nixpkgs.nixlore.dev>
References: <607282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607282#pullrequestreview-6516888884
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
❯ nix-prefetch-github flxo rogcat --rev v0.5.1
{
    "owner": "flxo",
    "repo": "rogcat",
    "rev": "aa0f5742ad4b8d49c877f8fa6c19c4f2716758fe",
    "hash": "sha256-N5MbHPOGR/BJYUfPufk4y0MEb6asMD/MdlXU436rrxA="
}
```

Upstream moved the tag, adding two clippy fixes and removing a github workflow.

Reviewed-by: NickCao <NickCao@users.noreply.github.com>
