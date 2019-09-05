From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz: 2.6.0 -> 2.6.1
Date: Thu, 05 Sep 2019 02:13:05 +0000
Message-ID: <68041.c528165737@nixpkgs.nixlore.dev>
In-Reply-To: <68041@nixpkgs.nixlore.dev>
References: <68041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68041#issuecomment-528165737
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin failure is because of meson, apparently:
```
builder for '/nix/store/hbcrbwi35vpacbyf1vnds6glhkc8akr0-meson-0.51.2.drv' failed with exit code 1
```

:(
