From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yojimbo: init at 1.1
Date: Thu, 11 Oct 2018 16:10:32 +0000
Message-ID: <48214.c429016801@nixpkgs.nixlore.dev>
In-Reply-To: <48214@nixpkgs.nixlore.dev>
References: <48214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48214#issuecomment-429016801
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48214&attempt_id=b435ee8c-df7f-4e52-b1e5-1a799bf47f61)

The following builds were skipped because they don't evaluate on x86_64-darwin: yojimbo

Partial log (click to expand)
```
Cannot nix-instantiate `yojimbo' because:
error: access to path '/private/var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-ndndx-vm/default.nix' is forbidden in restricted mode

```
