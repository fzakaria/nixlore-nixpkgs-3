From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] kerberos_server: allow choosing MIT or Heimdal
Date: Sat, 21 Apr 2018 20:00:11 +0000
Message-ID: <31832.c383325782@nixpkgs.nixlore.dev>
In-Reply-To: <31832@nixpkgs.nixlore.dev>
References: <31832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31832#issuecomment-383325782
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.31832&attempt_id=31ac3c74-609f-4661-aee2-df61835d9172)

The following builds were skipped because they don't evaluate on x86_64-linux: tests.kerberos_server

Partial log (click to expand)
```
Cannot nix-instantiate `tests.kerberos_server' because:
[31;1merror:[0m attribute 'kerberos_server' in selection path 'tests.kerberos_server' not found

```
