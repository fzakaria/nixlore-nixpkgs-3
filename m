From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [steam] Steam Remote Play Together no longer works; libtier0_s.so missing
Date: Tue, 27 Apr 2021 06:38:07 +0000
Message-ID: <86257.c827353135@nixpkgs.nixlore.dev>
In-Reply-To: <86257@nixpkgs.nixlore.dev>
References: <86257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86257#issuecomment-827353135
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please test the PR

```
$ nix-shell -p nixpkgs-review --run 'nixpkgs-review pr 120829 --package steam'
$ ./results/steam/bin/steam
```
