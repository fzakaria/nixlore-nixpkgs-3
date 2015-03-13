From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [new] sqldeveloper derivation
Date: Fri, 13 Mar 2015 06:28:32 +0000
Message-ID: <6777.c78829405@nixpkgs.nixlore.dev>
In-Reply-To: <6777@nixpkgs.nixlore.dev>
References: <6777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6777#issuecomment-78829405
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After needing some time for building on latest commit.
Installed and launched, it still works.

``` sh
cd repo/perso/nixpkgs && nix-env -f . -i sqldeveloper && sqldeveloper
```

![screenshot_2015-03-13_07-24-50](https://cloud.githubusercontent.com/assets/718812/6634025/69a5b8ea-c952-11e4-877b-1bce2f6fe70f.png)
