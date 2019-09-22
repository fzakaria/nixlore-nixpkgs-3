From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dtc: fix Python support
Date: Sun, 22 Sep 2019 08:38:25 +0000
Message-ID: <69234.r291496133@nixpkgs.nixlore.dev>
In-Reply-To: <69234@nixpkgs.nixlore.dev>
References: <69234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69234#pullrequestreview-291496133
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS (1 marked broken on master)
diff LGTM
executables seem to work

```
[7 built, 37 copied (126.3 MiB), 42.8 MiB DL]
https://github.com/NixOS/nixpkgs/pull/69234
1 package are marked as broken and were skipped:
odroid-xu3-bootloader

5 package were build:
diffoscope dtc fwts python37Packages.libfdt ubootTools
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
