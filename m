From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csv2svn: 2.4.0 -> 2.5.0
Date: Tue, 02 Oct 2018 07:06:50 +0000
Message-ID: <47635.c426170910@nixpkgs.nixlore.dev>
In-Reply-To: <47635@nixpkgs.nixlore.dev>
References: <47635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47635#issuecomment-426170910
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47635&attempt_id=3f18ca50-f23f-41f5-8187-577071ee3803)

The following builds were skipped because they don't evaluate on x86_64-linux: csv2svn

Partial log (click to expand)
```
Cannot nix-instantiate `csv2svn' because:
error: attribute 'csv2svn' in selection path 'csv2svn' not found

```
