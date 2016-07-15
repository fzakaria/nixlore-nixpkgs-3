From: "polendri" <polendri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Terraria server service
Date: Fri, 15 Jul 2016 22:20:16 +0000
Message-ID: <16832.c233083129@nixpkgs.nixlore.dev>
In-Reply-To: <16832@nixpkgs.nixlore.dev>
References: <16832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16832#issuecomment-233083129
X-GitHub-Login: polendri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: opening directory ‘/tmp/nix-build-python3.5-pytest-2.9.2.drv-0/pytest-of-travis/pytest-0/testdir/test_cache_writefail_permissions0/.cache’: Permission denied
```

```
error: opening directory ‘/private/var/folders/my/m6ynh3bn6tq06h7xr3js0z7r0000gn/T/nix-build-python3.5-pytest-2.9.2.drv-0/pytest-of-travis/pytest-0/testdir/test_cache_failure_warns0/.cache’: Permission denied
```

Yeah I don't see how that could be a result of these changes?
