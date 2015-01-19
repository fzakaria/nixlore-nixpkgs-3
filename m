From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add openjdk8
Date: Mon, 19 Jan 2015 10:30:47 +0000
Message-ID: <5833.c70473168@nixpkgs.nixlore.dev>
In-Reply-To: <5833@nixpkgs.nixlore.dev>
References: <5833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5833#issuecomment-70473168
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I'm trying to build it locally. However I have a question: why does the build depend on openjdk-7u65b32 ?

```
$ nix-store -qR /nix/store/7mzgw3g2vz497rfgpkwcrjc9aw8mk3jh-openjdk-8u25b18.drv|grep jdk-7
/nix/store/fff7rj7gr0rfs18fa652sd1ggr6c6c5j-openjdk-7u65-b32.tar.xz.drv
/nix/store/18zrp40zp9abg77nq5brrkm54vcqpv5v-openjdk-7u65b32.drv
```
