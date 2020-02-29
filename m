From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] swaylock-effects: init at 1.6.0
Date: Sat, 29 Feb 2020 01:14:28 +0000
Message-ID: <81306.r366763576@nixpkgs.nixlore.dev>
In-Reply-To: <81306@nixpkgs.nixlore.dev>
References: <81306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81306#pullrequestreview-366763576
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. Doesn't work for me (`pam_authenticate failed: authentication information unavailable`), but neither does normal `swaylock`, and it's likely because I'm not on NixOS.

```
[3 built, 1 copied (0.0 MiB), 0.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/81306
7 package marked as broken and skipped:
crossLibcStdenv linuxPackages_4_4.sysdig linuxPackages_4_9.sysdig linuxPackages_hardkernel_4_14.sysdig synfigstudio telepathy-salut telepathy_salut

1 package built:
swaylock-effects
```

Reviewed-by: cole-h <cole-h@users.noreply.github.com>
