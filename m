From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vala_0_38, vala_0_40, vala_0_42: add configuration to disable graphviz (to reduce closure size)
Date: Mon, 14 Jan 2019 02:58:32 +0000
Message-ID: <53000.c453892038@nixpkgs.nixlore.dev>
In-Reply-To: <53000@nixpkgs.nixlore.dev>
References: <53000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53000#issuecomment-453892038
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 0.42.4 build failure appears unrelated?  Error shows as:
```
warning: unable to download 'https://cache.nixos.org/nar/1mrdj0g4q5zq83jz88dapj47xj47nzkvsg4i7sjamh7p9di3x34x.nar.xz': HTTP error 503; retrying in 331 ms
error 7 while decompressing xz file
```

As for the 0.40.12 build failure, that's legit; upstream made the same changes as 0.42, so I did the same thing and fixed the patch merge conflict and just force-pushed.

All three versions build successfully when I build them locally with the new versions/hashes from `master`.
