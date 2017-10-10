From: "waldheinz" <waldheinz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS option boot.extraModprobeConfig not avaible in initrd
Date: Tue, 10 Oct 2017 10:55:40 +0000
Message-ID: <25456.c335436183@nixpkgs.nixlore.dev>
In-Reply-To: <25456@nixpkgs.nixlore.dev>
References: <25456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25456#issuecomment-335436183
X-GitHub-Login: waldheinz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have root on ZFS, and my

```
boot.extraModprobeConfig = "options zfs zfs_arc_max=4194304";
```

seems to be ignored because of this as well.
