From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncspot: init at 2019-10-12
Date: Sat, 19 Oct 2019 07:31:27 +0000
Message-ID: <71345.r304200658@nixpkgs.nixlore.dev>
In-Reply-To: <71345@nixpkgs.nixlore.dev>
References: <71345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71345#pullrequestreview-304200658
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS
diff LGTM
executable seems to work
regular spotify doesn't play sound on my laptop, so couldnt verify, but was able to login and pull up my music

```
https://github.com/NixOS/nixpkgs/pull/71345
1 package were build:
ncspot
```
```
[nix-shell:~/.cache/nix-review/pr-71345-1]$ nix path-info -Sh ./results/ncspot
/nix/store/y23vmkrmygcf9pky1w2k4hkzmxrw3hvr-ncspot-unstable-2019-10-12        89.0M
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
