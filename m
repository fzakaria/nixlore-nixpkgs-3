From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chkcrontab: init at 1.7
Date: Mon, 05 Mar 2018 15:57:16 +0000
Message-ID: <35347.c370465881@nixpkgs.nixlore.dev>
In-Reply-To: <35347@nixpkgs.nixlore.dev>
References: <35347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35347#issuecomment-370465881
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35347&attempt_id=8c79a19e-f757-4d81-b8a4-aeb16dc44251)

Partial log (click to expand)
```
W: 19: @monthly Missing User
w:     USER_NOT_FOUND: User "Missing" not found.
E: There were 2 errors and 3 warnings.
See http://goo.gl/7XS9q for more info.
W: Cron will not process this file - its name must match [A-Za-z0-9_-]+ .
W: 5: 1 * * * * not_a_user Command with %
w:    BARE_PERCENT: A bare % is a line break in crontab and is commonly not intended.
W: There were 2 warnings.
See http://goo.gl/7XS9q for more info.
/nix/store/rqgn641k09hz63j7cjm5v8jxm83h2ww4-chkcrontab-1.7
```
