From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] b2sum: init at 20160619
Date: Sat, 04 Aug 2018 15:05:26 +0000
Message-ID: <44459.c410455762@nixpkgs.nixlore.dev>
In-Reply-To: <44459@nixpkgs.nixlore.dev>
References: <44459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44459#issuecomment-410455762
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that `b2sum` is already part of `coreutils` since release 8.26

```
root@link> readlink $(which b2sum)
/nix/store/jd2j5s966bwhgvrj9fw1jjrxr8m0m33r-coreutils-8.29/bin/b2sum
```

Since this is in `stdenv`, I don't think there's any need for this package I'm afraid?
