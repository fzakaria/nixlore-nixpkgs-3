From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libsmbios: 2.3.2 -> 2.3.3
Date: Sat, 25 Nov 2017 15:25:52 +0000
Message-ID: <31538.c346947081@nixpkgs.nixlore.dev>
In-Reply-To: <31538@nixpkgs.nixlore.dev>
References: <31538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31538#issuecomment-346947081
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that `fwupd` has been updated to 1.0.1 this builds fine:

```shell
Result in /tmp/nox-review-w8aw03jy
total 0
lrwxrwxrwx 1 zzzz users 59 25 nov.  16:21 result -> /nix/store/kddwbm3qxiw7dybjm8g00jpgf0d5mrb2-libsmbios-2.3.3
lrwxrwxrwx 1 zzzz users 55 25 nov.  16:21 result-2 -> /nix/store/h5l00lsycs0ypyx4p288d9zip9y08v95-fwupd-1.0.1
lrwxrwxrwx 1 zzzz users 54 25 nov.  16:21 result-3 -> /nix/store/hfal12b1zb2khl01g7xxwflrrhzn68mk-fwupdate-8
```

@disassembler not WIP anymore if you wish to re-check
