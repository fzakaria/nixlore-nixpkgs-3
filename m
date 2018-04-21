From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] kerberos_server: allow choosing MIT or Heimdal
Date: Sat, 21 Apr 2018 19:53:03 +0000
Message-ID: <31832.c383325366@nixpkgs.nixlore.dev>
In-Reply-To: <31832@nixpkgs.nixlore.dev>
References: <31832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31832#issuecomment-383325366
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.31832&attempt_id=097432a6-55f0-428c-8422-ba375792ba2d)

The following builds were skipped because they don't evaluate on aarch64-linux: tests.kerberos

Partial log (click to expand)
```
Cannot nix-instantiate `tests.kerberos' because:
[31;1merror:[0m attribute 'kerberos' in selection path 'tests.kerberos' not found

```
