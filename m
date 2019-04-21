From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sky: init at 2.1.7369
Date: Sun, 21 Apr 2019 17:45:02 +0000
Message-ID: <50911.c485269838@nixpkgs.nixlore.dev>
In-Reply-To: <50911@nixpkgs.nixlore.dev>
References: <50911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50911#issuecomment-485269838
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't run on my machine:
```
./result/bin/sky: error while loading shared libraries: libavcodec-ffmpeg.so.56: cannot open shared object file: No such file or directory
```
I did package this thing some time ago using autoPatchelfHook. Here's some WIP of updating this to the newest version:
https://github.com/NixOS/nixpkgs/commit/ff529a2447d53f29edded0c8d7441393ce83f2ab
