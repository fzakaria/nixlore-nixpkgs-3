From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nftables: build documentation
Date: Wed, 13 Nov 2019 07:51:02 +0000
Message-ID: <73324.r316050527@nixpkgs.nixlore.dev>
In-Reply-To: <73324@nixpkgs.nixlore.dev>
References: <73324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73324#pullrequestreview-316050527
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS
diff LGTM

~100k difference in closure size
```
[2 built, 4 copied (19.2 MiB), 2.1 MiB DL]
https://github.com/NixOS/nixpkgs/pull/73324
1 package were build:
nftables
```
```
[23:50:00] jon@jon-desktop /home/jon/projects/nixpkgs (master)
$ nix path-info -Sh ./result
/nix/store/rkja2w44p9xf5rw9wdpyw259smkqmpim-nftables-0.9.2        37.8M
[nix-shell:/home/jon/.cache/nix-review/pr-73324]$ nix path-info -Sh ./results/nftables
/nix/store/5732r7m3n0mfg446m1zpf4ynzjmbk6hn-nftables-0.9.2        37.9M
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
