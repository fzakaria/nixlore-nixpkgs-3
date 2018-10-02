From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csv2svn: 2.4.0 -> 2.5.0
Date: Tue, 02 Oct 2018 07:06:20 +0000
Message-ID: <47635.c426170818@nixpkgs.nixlore.dev>
In-Reply-To: <47635@nixpkgs.nixlore.dev>
References: <47635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47635#issuecomment-426170818
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47635&attempt_id=5eb6264a-06b4-4f7c-ac50-a10708344f42)

The following builds were skipped because they don't evaluate on x86_64-darwin: csv2svn

Partial log (click to expand)
```
Cannot nix-instantiate `csv2svn' because:
error: attribute 'csv2svn' in selection path 'csv2svn' not found

```
