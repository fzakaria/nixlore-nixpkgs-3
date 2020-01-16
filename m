From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pydicom: init at 1.3.0
Date: Thu, 16 Jan 2020 20:24:53 +0000
Message-ID: <77839.r344192289@nixpkgs.nixlore.dev>
In-Reply-To: <77839@nixpkgs.nixlore.dev>
References: <77839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77839#pullrequestreview-344192289
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff LGTM
commit LGTM
upstream seems active
has tests :+1: 

upstream seems aware of python38 failure and has fix on master: https://github.com/pydicom/pydicom/issues/937
```
[3 built (1 failed), 5 copied (25.7 MiB), 4.0 MiB DL]
error: build of '/nix/store/savnxzbq8bzp7mwnbr7vqfam7p59ivi6-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/77839
1 package failed to build:
python38Packages.pydicom

2 package were built:
python27Packages.pydicom python37Packages.pydicom
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
