From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.confluent-kafka: 1.0.0 -> 1.0.1
Date: Tue, 02 Jul 2019 15:50:39 +0000
Message-ID: <64128.r256988181@nixpkgs.nixlore.dev>
In-Reply-To: <64128@nixpkgs.nixlore.dev>
References: <64128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64128#pullrequestreview-256988181
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`$ nix-review pr 64128` fails

but the python{,3}Packages.streamz is broken for different reasons on master. (pytest-mock fails to build)

```
[4 built (2 failed), 109 copied (485.6 MiB), 92.8 MiB DL]
error: build of '/nix/store/fim7413pnay604b1yb9w0njdj8qqwv01-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/64128
2 package failed to build:
python27Packages.streamz python37Packages.streamz

2 package were build:
python27Packages.confluent-kafka python37Packages.confluent-kafka
```
