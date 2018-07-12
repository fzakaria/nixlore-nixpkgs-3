From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libphonenumber: init at 8.9.9
Date: Thu, 12 Jul 2018 05:20:52 +0000
Message-ID: <43397.c404392595@nixpkgs.nixlore.dev>
In-Reply-To: <43397@nixpkgs.nixlore.dev>
References: <43397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43397#issuecomment-404392595
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43397&attempt_id=a3ff3fb9-221e-4874-a84e-f3c469175a39)

The following builds were skipped because they don't evaluate on x86_64-darwin: libphonenumber

Partial log (click to expand)
```
Cannot nix-instantiate `libphonenumber' because:
[31;1merror:[0m attribute 'libphonenumber' in selection path 'libphonenumber' not found

```
