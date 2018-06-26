From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jd-gui: 0.3.5 -> 1.4.0
Date: Tue, 26 Jun 2018 17:40:32 +0000
Message-ID: <42623.c400401928@nixpkgs.nixlore.dev>
In-Reply-To: <42623@nixpkgs.nixlore.dev>
References: <42623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42623#issuecomment-400401928
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42623&attempt_id=f63ee951-e54a-4d92-9ecb-499d05df1eb1)

The following builds were skipped because they don't evaluate on aarch64-linux: jd-gui

Partial log (click to expand)
```
Cannot nix-instantiate `jd-gui' because:
error: callPackage_i686 not supported on system 'aarch64-linux'

```
