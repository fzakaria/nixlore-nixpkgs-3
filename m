From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bindfs: 1.14.0 -> 1.14.1
Date: Mon, 15 Jul 2019 07:12:17 +0000
Message-ID: <64768.r261655948@nixpkgs.nixlore.dev>
In-Reply-To: <64768@nixpkgs.nixlore.dev>
References: <64768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64768#pullrequestreview-261655948
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS
diff LGTM
binary works
seems to be a leaf package

According to changelog should be fairly mundane bug fix
```
2019-06-26  Martin Pärtel <martin dot partel at gmail dot com>

	* Resolve symlinks in readdir() so correct attributes are returned (issue #76).
	* Released 1.14.1
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
