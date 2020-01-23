From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.azure-mgmt-storage: 7.0.0 -> 7.1.0
Date: Thu, 23 Jan 2020 00:35:55 +0000
Message-ID: <78301.c577452281@nixpkgs.nixlore.dev>
In-Reply-To: <78301@nixpkgs.nixlore.dev>
References: <78301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78301#issuecomment-577452281
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @kamadorueda this what i meant by being fragile by directly relying on azure packages :)
```
  Requirement already satisfied: oyaml==0.9 in /nix/store/dpqnnjfhamb7gmfp011c0kajl3zi9f25-python3.7-oyaml-0.9/lib/python3.7/site-packages (from fluidasserts==20.1.28253) (0.9)
  ERROR: Could not find a version that satisfies the requirement azure-mgmt-storage==7.0.0 (from fluidasserts==20.1.28253) (from versions: none)
  ERROR: No matching distribution found for azure-mgmt-storage==7.0.0 (from fluidasserts==20.1.28253)
```
