From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libphonenumber: init at 8.9.9
Date: Thu, 12 Jul 2018 05:21:00 +0000
Message-ID: <43397.c404392618@nixpkgs.nixlore.dev>
In-Reply-To: <43397@nixpkgs.nixlore.dev>
References: <43397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43397#issuecomment-404392618
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43397&attempt_id=7ae1bd3a-8835-4971-b6dd-507928dd0ba0)

The following builds were skipped because they don't evaluate on aarch64-linux: libphonenumber

Partial log (click to expand)
```
Cannot nix-instantiate `libphonenumber' because:
error: attribute 'libphonenumber' in selection path 'libphonenumber' not found

```
