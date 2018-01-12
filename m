From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notary: init at 0.5.1
Date: Fri, 12 Jan 2018 13:36:38 +0000
Message-ID: <32712.r88477953@nixpkgs.nixlore.dev>
In-Reply-To: <32712@nixpkgs.nixlore.dev>
References: <32712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32712#pullrequestreview-88477953
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
remote: Compressing objects: 100% (1835/1835), done.
remote: Total 2219 (delta 240), reused 1715 (delta 202), pack-reused 0
Receiving objects: 100% (2219/2219), 5.95 MiB | 12.11 MiB/s, done.
Resolving deltas: 100% (240/240), done.
From https://github.com/theupdateframework/notary
 * tag               v0.4.3     -> FETCH_HEAD
Switched to a new branch 'fetchgit'
output path '/nix/store/g0x3f272dhwns82v2ygaa3w72y2gbhkp-notary' has r:sha256 hash '1j75973a6vciwcrqxbzvk6smr5s502dsa43723g3k9f33nz8lyhz' when '1max6rgangmw892l8zpijhx5bj9zllqim457k1dq7vf1mzybihr6' was expected
cannot build derivation '/nix/store/ns172gx6y2104328xhl5yqp4i7d6bs0z-notary-0.4.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/ns172gx6y2104328xhl5yqp4i7d6bs0z-notary-0.4.3.drv' failed
```
