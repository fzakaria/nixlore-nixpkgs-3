From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bump version of Dwarf Fortress to 40_09. Build graphics library for dwar...
Date: Tue, 26 Aug 2014 15:42:53 +0000
Message-ID: <3703.c53441895@nixpkgs.nixlore.dev>
In-Reply-To: <3703@nixpkgs.nixlore.dev>
References: <3703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3703#issuecomment-53441895
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On running I'm getting a really strange error

```
./libs/Dwarf_Fortress: /nix/store/m9p1r0p6qlaw5wy5hnwpii323la3s8j3-glibc-2.12.2/lib/libc.so.6: version `GLIBC_2.17' not found (required by /nix/store/8la6x8d01hr001gjwglaji59gxmaghq9-libdrm-2.4.56/lib/libdrm.so.2)
./libs/Dwarf_Fortress: /nix/store/m9p1r0p6qlaw5wy5hnwpii323la3s8j3-glibc-2.12.2/lib/libc.so.6: version `GLIBC_2.17' not found (required by /nix/store/dbm94zdl6zwjw88lwfzaq9jknnysfdhz-glib-2.40.0/lib/libglib-2.0.so.0)
```

That ancient glibc does exist on my system, but it isn't in the closure. Maybe I have something bad in my env.
