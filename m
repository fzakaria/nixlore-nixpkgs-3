From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] kerberos_server: allow choosing MIT or Heimdal
Date: Sat, 21 Apr 2018 20:04:23 +0000
Message-ID: <31832.c383326009@nixpkgs.nixlore.dev>
In-Reply-To: <31832@nixpkgs.nixlore.dev>
References: <31832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31832#issuecomment-383326009
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.31832&attempt_id=69f394df-7086-4e9a-84ec-5225967db4e9)

The following builds were skipped because they don't evaluate on x86_64-linux: tests.kerberos

Partial log (click to expand)
```
Cannot nix-instantiate `tests.kerberos' because:
[31;1merror:[0m attribute 'kerberos' in selection path 'tests.kerberos' not found

```
