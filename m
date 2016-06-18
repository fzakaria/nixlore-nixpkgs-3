From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] influxdb: 0.9.4 -> 0.13.0
Date: Sat, 18 Jun 2016 20:22:30 +0000
Message-ID: <16172.c226962978@nixpkgs.nixlore.dev>
In-Reply-To: <16172@nixpkgs.nixlore.dev>
References: <16172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16172#issuecomment-226962978
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, premature merging on my part. It fails to evaluate:

```
[aristid@cobalt:~/nixpkgs-dev]$ nix-build . -A pkgs.influxdb
error: opening file ‘/home/aristid/nixpkgs-dev/pkgs/development/development/go-modules/libs.json’: No such file or directory
(use ‘--show-trace’ to show detailed location information)
```

I suspect this is just a file that you forgot to git-add, @zimbatm ?
