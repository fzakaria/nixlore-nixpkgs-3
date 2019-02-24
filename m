From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra: 2.3.4 -> 2.4.2
Date: Sun, 24 Feb 2019 04:58:14 +0000
Message-ID: <51877.r207135694@nixpkgs.nixlore.dev>
In-Reply-To: <51877@nixpkgs.nixlore.dev>
References: <51877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51877#pullrequestreview-207135694
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

If this unbreaks xpra, it should remove the `broken=true;` meta attribute. When I run `nix-review pr 51877`, it says 

```
4 package are marked as broken and were skipped:
ib-controller run-scaled winswitch xpra
```
so there might be more broken things to contend with.
