From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: init at 2.0.1
Date: Tue, 22 Mar 2016 20:17:00 +0000
Message-ID: <14124.c200002322@nixpkgs.nixlore.dev>
In-Reply-To: <14124@nixpkgs.nixlore.dev>
References: <14124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14124#issuecomment-200002322
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I cherry-picked to 16.03 (where I want to use it) and rebuilt, I get:

```
rmdir: failed to remove '/nix/store/191wxvaimw85glsky9xpyh6ddlaxwz5a-slack-2.0.1/usr': Directory not empty
builder for ‘/nix/store/z617zbw317qaqvyi1y0m321alkgm9pcc-slack-2.0.1.drv’ failed with exit code 1
error: build of ‘/nix/store/z617zbw317qaqvyi1y0m321alkgm9pcc-slack-2.0.1.drv’ failed
```
