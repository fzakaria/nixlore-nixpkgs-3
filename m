From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protolock: init at 0.14.1
Date: Tue, 01 Oct 2019 17:00:13 +0000
Message-ID: <70167.r295751413@nixpkgs.nixlore.dev>
In-Reply-To: <70167@nixpkgs.nixlore.dev>
References: <70167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70167#pullrequestreview-295751413
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS
diff LGTM (with @kalbasit comment)
executable seems to work

```
[5 built, 1 copied (43.0 MiB), 5.9 MiB DL]
https://github.com/NixOS/nixpkgs/pull/70167
1 package were build:
protolock
```
```
$ nix path-info -Sh ./results/protolock
/nix/store/kqv5r3yz90sb87mmrylmz562861wbac2-protolock-0.14.1       8.3M
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
