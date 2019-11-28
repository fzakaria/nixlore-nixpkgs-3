From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perf: build with python3
Date: Thu, 28 Nov 2019 11:13:41 +0000
Message-ID: <74464.c559451886@nixpkgs.nixlore.dev>
In-Reply-To: <74464@nixpkgs.nixlore.dev>
References: <74464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74464#issuecomment-559451886
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ ldd /nix/store/xf16y7ssim9pa1zcfp3cyhazk4g8dd49-perf-linux-4.19.85/bin/.perf-wrapped | grep python
        libpython3.7m.so.1.0 => /nix/store/drr8qcgiccfc5by09r5zc30flgwh1mbx-python3-3.7.5/lib/libpython3.7m.so.1.0 (0x00007ff4a5761000)
```
