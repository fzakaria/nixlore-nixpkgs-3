From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python37Packages.cupy: 5.2.0 -> 5.4.0
Date: Tue, 07 May 2019 16:09:34 +0000
Message-ID: <59651.c490145733@nixpkgs.nixlore.dev>
In-Reply-To: <59651@nixpkgs.nixlore.dev>
References: <59651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59651#issuecomment-490145733
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds ok locally with a nix-review
```shell
2 package were build:
python27Packages.cupy python37Packages.cupy
```

But that gcc5 in native build inputs is a remnant of the package init. It's probably not warranted anymore and should use the default gcc.
