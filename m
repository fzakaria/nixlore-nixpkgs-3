From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] powerdns: 4.1.9 -> 4.1.10 (CVE-2019-10162, CVE-2019-10163)
Date: Thu, 04 Jul 2019 01:23:48 +0000
Message-ID: <64272.r257793398@nixpkgs.nixlore.dev>
In-Reply-To: <64272@nixpkgs.nixlore.dev>
References: <64272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64272#pullrequestreview-257793398
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`$ nix-review pr 64272` passes on NixOS
diff LGTM
binaries work

```
[3 built, 17 copied (370.3 MiB), 44.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/64272
1 package were build:
powerdns
```

```
./results/powerdns/bin/pdns_control --help
syntax:

  --chroot=...
...
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
