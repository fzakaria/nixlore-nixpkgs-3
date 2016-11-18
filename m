From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bugseverywhere: Fix to contain libbe
Date: Fri, 18 Nov 2016 09:47:57 +0000
Message-ID: <20517.r9193940@nixpkgs.nixlore.dev>
In-Reply-To: <20517@nixpkgs.nixlore.dev>
References: <20517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20517#pullrequestreview-9193940
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Furthermore, can you remove 

```
bugseverywhere = callPackage ../applications/version-management/bugseverywhere {};
```

from `python-packages.nix` since it doesn't belong there. Only libraries should be called via `python-packages.nix`.
