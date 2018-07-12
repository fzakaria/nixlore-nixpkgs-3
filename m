From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libphonenumber: init at 8.9.9
Date: Thu, 12 Jul 2018 05:20:47 +0000
Message-ID: <43397.c404392584@nixpkgs.nixlore.dev>
In-Reply-To: <43397@nixpkgs.nixlore.dev>
References: <43397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43397#issuecomment-404392584
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43397&attempt_id=f6d0e924-d071-457f-aa08-f51123e01157)

The following builds were skipped because they don't evaluate on x86_64-linux: libphonenumber

Partial log (click to expand)
```
Cannot nix-instantiate `libphonenumber' because:
error: attribute 'libphonenumber' in selection path 'libphonenumber' not found

```
