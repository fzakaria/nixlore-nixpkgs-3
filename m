From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librepcb: 20181031 -> 0.1.0
Date: Mon, 26 Nov 2018 22:21:34 +0000
Message-ID: <51087.c441822314@nixpkgs.nixlore.dev>
In-Reply-To: <51087@nixpkgs.nixlore.dev>
References: <51087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51087#issuecomment-441822314
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Homepage should be `https://librepcb.org/` now.

Note: nix won't see this as a newer version so users will need to uninstall `librepcb-20181031` then install `librepcb-0.1.0`

```shell
nix-repl> lib.versionOlder "20181031" "0.1.0"
false
```
