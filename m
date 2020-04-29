From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] python3Packages.azure*: bump, azure-cli: 2.2.0 -> 2.4.0
Date: Wed, 29 Apr 2020 00:49:21 +0000
Message-ID: <85826.c620929222@nixpkgs.nixlore.dev>
In-Reply-To: <85826@nixpkgs.nixlore.dev>
References: <85826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85826#issuecomment-620929222
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess this is sort of expected?
```
$ nixpkgs-review pr 85826
...
3 packages failed to build:
python27Packages.azure python37Packages.azure python38Packages.azure
...
```

But the build output in the resulting shell works fine based on some sanity checks.

Thanks for maintaining this!
