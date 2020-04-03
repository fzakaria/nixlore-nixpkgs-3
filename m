From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.03] python3Packages.pint: 0.9 -> 0.11
Date: Fri, 03 Apr 2020 22:20:45 +0000
Message-ID: <84216.c608719532@nixpkgs.nixlore.dev>
In-Reply-To: <84216@nixpkgs.nixlore.dev>
References: <84216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84216#issuecomment-608719532
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bhipple backported #84197 
@GrahamcOfBorg build python37Packages.pint python38Packages.pint datasette
Builds clean locally with ``nixpkgs-review pr 84216``:

```
https://github.com/NixOS/nixpkgs/pull/84216
17 package marked as broken and skipped:
linuxPackages_hardkernel_4_14.prl-tools php72Packages-unit.php_excel php72Packages-unit.v8 php72Packages-unit.v8js php72Packages.php_excel php72Packages.v8 php72Packages.v8js php73Packages-unit.php_excel php73Packages-unit.v8 php73Packages.php_excel php73Packages.v8 php74Packages-unit.php_excel php74Packages-unit.v8 php74Packages.php_excel php74Packages.v8 python37Packages.notify python38Packages.notify

3 package built:
datasette python37Packages.pint python38Packages.pint
```
