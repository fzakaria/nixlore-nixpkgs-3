From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Let folks try xi-editor (`xi-core`) and various front-ends.
Date: Tue, 16 Oct 2018 22:36:09 +0000
Message-ID: <48593.c430425145@nixpkgs.nixlore.dev>
In-Reply-To: <48593@nixpkgs.nixlore.dev>
References: <48593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48593#issuecomment-430425145
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failure seems unrelated, at least I sure hope so! Snippet:
```
undefined variable 'xenPackages' at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/eval-0-gleber.ewr1.nix.ci/pkgs/top-level/all-packages.nix:19705:9
```

EDIT: Nope I somehow dropped xenPackages when putting this together :3 :innocent:
