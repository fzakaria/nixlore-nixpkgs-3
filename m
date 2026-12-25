From: "sachin-sankar" <sachin-sankar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limusic: init at 1.5.0
Date: Fri, 25 Dec 2026 06:33:56 +0000
Message-ID: <602861.rc5053176709@nixpkgs.nixlore.dev>
In-Reply-To: <602861.rc5047520425@nixpkgs.nixlore.dev>
References: <602861@nixpkgs.nixlore.dev> <602861.rc5047520425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602861#discussion_r5053176709
X-GitHub-Login: sachin-sankar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/limusic/package.nix b/pkgs/by-name/li/limusic/package.nix

Removed `doCheck = false`, all tests pass
```
limusic-1.5.0> test result: ok. 393 passed; 0 failed; 12 ignored; 0 measured; 0 filtered out; finished in 10.07s
```
