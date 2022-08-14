From: "ParetoOptimalDev" <ParetoOptimalDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libblockdev errors in journal
Date: Sun, 14 Aug 2022 21:07:08 +0000
Message-ID: <43989.c1214448882@nixpkgs.nixlore.dev>
In-Reply-To: <43989@nixpkgs.nixlore.dev>
References: <43989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43989#issuecomment-1214448882
X-GitHub-Login: ParetoOptimalDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm affected by this.

I'm assuming maybe this doesn't break anything because the built-in config is used per the expanded message:

```
Aug 14 16:04:50 udisksd[54289]: Failed to load config files: Failed to get contents of the config dir (/etc/libblockdev/conf.d/)Error opening directory “/etc/libblockdev/conf.d/”: No such file or directory. Using the built-in config
```

Maybe this can be closed then?
