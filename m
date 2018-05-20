From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 0ad: 0.0.22 -> 0.0.23
Date: Sun, 20 May 2018 10:33:39 +0000
Message-ID: <40807.c390471678@nixpkgs.nixlore.dev>
In-Reply-To: <40807@nixpkgs.nixlore.dev>
References: <40807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40807#issuecomment-390471678
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40807&attempt_id=feac3228-775f-48bb-a5be-c050d7ffaecb)

The following builds were skipped because they don't evaluate on x86_64-darwin: 0ad

Partial log (click to expand)
```
Cannot nix-instantiate `0ad' because:
[31;1merror:[0m attribute '0ad' in selection path '0ad' not found

```
