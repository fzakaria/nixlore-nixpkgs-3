From: "ashgillman" <ashgillman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pytestrunner: 2.6.2 -> 3.0
Date: Thu, 18 Jan 2018 00:12:41 +0000
Message-ID: <33977.c358493333@nixpkgs.nixlore.dev>
In-Reply-To: <33977@nixpkgs.nixlore.dev>
References: <33977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33977#issuecomment-358493333
X-GitHub-Login: ashgillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How do you review with nox? I have run `nox-review wip --against master`, seems to be building 411 packages.

I have also added:
```
⚡ cat .config/nixpkgs/nix.conf
gc-keep-outputs = true
build-max-jobs = 5
build-cores = 2
build-use-sandbox = true
```

How can I verify that I am indeed building in a sandbox?
