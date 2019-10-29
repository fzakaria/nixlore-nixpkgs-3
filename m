From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.html2text: Downgrade for old Python versions
Date: Tue, 29 Oct 2019 03:26:33 +0000
Message-ID: <72211.r308258301@nixpkgs.nixlore.dev>
In-Reply-To: <72211@nixpkgs.nixlore.dev>
References: <72211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72211#pullrequestreview-308258301
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS (1 broken on master)
diff LGTM

```
[3 built (1 failed), 58 copied (243.7 MiB), 86.0 MiB DL]
error: build of '/nix/store/452rb2a8rnnrhi5l02kljwaws2xmyqx0-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/72211
1 package failed to build:
python27Packages.weboob

4 package were build:
calibre python27Packages.geeknote python27Packages.html2text trytond
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
