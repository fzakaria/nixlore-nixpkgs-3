From: "gautema" <gautema@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgbackrest: 2.58.0 -> 2.60.2
Date: Mon, 21 Dec 2026 18:20:33 +0000
Message-ID: <589381.c7922195938@nixpkgs.nixlore.dev>
In-Reply-To: <589381@nixpkgs.nixlore.dev>
References: <589381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589381#issuecomment-7922195938
X-GitHub-Login: gautema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221182033.6XdOXAeEQaL0ZG9lEwi6nrq6n6YSjPXa_TZVHZq1x2k@z>

Hi @tcoenraad @zaninime and @NoobInTheNet

I have rebased your changes into a new branch and bumped pgbackrest to 2.60.2. ~~Your branch is based on an older master, so merging it as it is would remove me as a maintainer.~~

https://github.com/gautema/nixpkgs/tree/pgbackrest-2.60.2

I have built it on aarch64-darwin, aarch64-linux and x86_64-linux, and the NixOS tests pass on x86_64-linux. Take the commit to this PR, or I can open a new one, both work fine.

```shell
git fetch https://github.com/gautema/nixpkgs pgbackrest-2.60.2 && git reset --hard FETCH_HEAD && git push --force
```

Edit: I was wrong about the maintainers list. The PR doesn't touch it, so merging keeps master's version. Thanks for the 2.60.2 commit, @tcoenraad!
