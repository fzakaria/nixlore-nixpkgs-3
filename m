From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duo-unix: 1.11.2 -> 1.11.3
Date: Mon, 21 Oct 2019 20:45:24 +0000
Message-ID: <71551.r304839376@nixpkgs.nixlore.dev>
In-Reply-To: <71551@nixpkgs.nixlore.dev>
References: <71551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71551#pullrequestreview-304839376
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS
diff LGTM
executable seems to work

```
[3 built, 0.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/71551
1 package were build:
duo-unix
```
```
[nix-shell:~/.cache/nix-review/pr-71551]$ nix path-info -Sh ./results/duo-unix
/nix/store/07pxhfnj7cr5db87azq5rgilncgalhv0-duo-unix-1.11.3       52.7M
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
