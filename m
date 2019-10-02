From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spring-boot: init at 2.1.9
Date: Wed, 02 Oct 2019 22:57:05 +0000
Message-ID: <70282.r296570444@nixpkgs.nixlore.dev>
In-Reply-To: <70282@nixpkgs.nixlore.dev>
References: <70282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70282#pullrequestreview-296570444
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS
diff LGTM
executable appears to work

```
[3 built, 28 copied (265.4 MiB), 93.5 MiB DL]
https://github.com/NixOS/nixpkgs/pull/70282
1 package were build:
spring-boot
```
```
[nix-shell:~/.cache/nix-review/pr-70282]$ nix path-info -Sh ./results/spring-boot
/nix/store/2znr28c2p56z9hpbdj7cckzb7wa0zwav-spring-boot-2.1.8    483.5M
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
