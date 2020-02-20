From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.azure-core: 1.2.1 -> 1.2.2
Date: Thu, 20 Feb 2020 23:00:20 +0000
Message-ID: <80658.r362296349@nixpkgs.nixlore.dev>
In-Reply-To: <80658@nixpkgs.nixlore.dev>
References: <80658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80658#pullrequestreview-362296349
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

failure unrelated:
```
  ERROR: Could not find a version that satisfies the requirement boto3==1.10.1 (from fluidasserts==20.1.33141) (from versions: none)
  ERROR: No matching distribution found for boto3==1.10.1 (from fluidasserts==20.1.33141)
```
```
error: build of '/nix/store/7ydd0rlvpnza3gbbrn03hs5jdpm4931m-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/80658
1 package failed to build:
fluidasserts

6 package built:
python37Packages.azure-core python37Packages.azure-identity python37Packages.azure-keyvault python37Packages.azure-keyvault-keys python37Packages.azure-keyvault-secrets python37Packages.azure-storage-file-share
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
