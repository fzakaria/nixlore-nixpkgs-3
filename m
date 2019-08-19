From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud: 16.0.3 -> 16.0.4
Date: Mon, 19 Aug 2019 22:46:29 +0000
Message-ID: <66979.r276853241@nixpkgs.nixlore.dev>
In-Reply-To: <66979@nixpkgs.nixlore.dev>
References: <66979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66979#pullrequestreview-276853241
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passed on NixOS
`nix--build ./nixpkgs/ -A nixosTests.nextcloud` passed on NixOS
diff LGTM
leaf package

```
[nix-shell:~/.cache/nix-review/pr-66979-1]$ nix-build ./nixpkgs/ -A nixosTests.nextcloud
...
/nix/store/hlcz9zq8cz2gd4igyyswrrd04yq4sl69-vm-test-run-nextcloud-basic
/nix/store/kiyk82043214a8kfmncbwwdjjv94asbm-vm-test-run-nextcloud-with-mysql-and-memcached
/nix/store/laxaak0rqc8pk3r65lar30piihlgx3li-vm-test-run-nextcloud-with-postgresql-and-redis
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
