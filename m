From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] grsecurity improvements
Date: Mon, 07 Apr 2014 21:46:39 +0000
Message-ID: <1187.c39787976@nixpkgs.nixlore.dev>
In-Reply-To: <1187@nixpkgs.nixlore.dev>
References: <1187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1187#issuecomment-39787976
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think probably the latest x-updates merge (perhaps 97f1a251ed5f5446c227d0ece8c0410222ab87ca even?) may have broken this patch: https://github.com/vcunat/nixpkgs/commit/e65703ec5e61bfdc181f2791d300a2cb67560375

I'm getting the following build failure now:

```
[pbuilding /nix/store/6wj0804jj186xdsngk75kj04k147pmp0-mesa+drivers-10.0.4
collision between `/nix/store/xhb9rcfswva5hsayg7fk2l70gqggmgpa-mesa-noglu-10.0.4/lib/libgbm.so' and `/nix/store/w39q5fgl6kbha90flmbfdrkxhg0shwq6-mesa-noglu-10.0.4-drivers/lib/libgbm.so' at /nix/store/9z6d76pz8rr7gci2n3igh5dqi7ac5xqj-builder.pl line 72.
[q
```

@vcunat: do you know how this can be fixed?
