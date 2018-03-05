From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chkcrontab: init at 1.7
Date: Mon, 05 Mar 2018 15:53:21 +0000
Message-ID: <35347.c370464459@nixpkgs.nixlore.dev>
In-Reply-To: <35347@nixpkgs.nixlore.dev>
References: <35347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35347#issuecomment-370464459
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35347&attempt_id=947b9329-ec3e-44e0-9cec-5be831fe8ef2)

Partial log (click to expand)
```
w:     USER_NOT_FOUND: User "Missing" not found.
E: There were 2 errors and 3 warnings.
See http://goo.gl/7XS9q for more info.
W: Cron will not process this file - its name must match [A-Za-z0-9_-]+ .
W: 5: 1 * * * * not_a_user Command with %
w:    BARE_PERCENT: A bare % is a line break in crontab and is commonly not intended.
W: There were 2 warnings.
See http://goo.gl/7XS9q for more info.
builder for ‘/nix/store/piwgdg0zv67hq13kfnjgx5bn1asvgdj5-chkcrontab-1.7.drv’ failed with exit code 1
error: build of ‘/nix/store/piwgdg0zv67hq13kfnjgx5bn1asvgdj5-chkcrontab-1.7.drv’ failed
```
