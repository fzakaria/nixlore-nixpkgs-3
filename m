From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.dde-network-utils: init at 0.1.2
Date: Fri, 05 Apr 2019 21:08:31 +0000
Message-ID: <59038.c480422740@nixpkgs.nixlore.dev>
In-Reply-To: <59038@nixpkgs.nixlore.dev>
References: <59038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59038#issuecomment-480422740
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The installed configuration file for pkg-config:

```
prefix=/nix/store/0xl6z46rffkb526dwx0a0ki1rhwv67w3-qtbase-5.12.0
exec_prefix=${prefix}
libdir=/nix/store/2j7jvx5qw9m7gmvpykp7vy3szlspsxnj-dde-network-utils-0.1.2/lib
includedir=/nix/store/2j7jvx5qw9m7gmvpykp7vy3szlspsxnj-dde-network-utils-0.1.2/include/libddenetworkutils


Name: libddenetworkutils
Description: libddenetworkutils
Version: 1.0.0
Libs: -L${libdir} -ldde-network-utils 
Cflags: -I${includedir}
```

I am not sure whether the first line can stay as it is.
