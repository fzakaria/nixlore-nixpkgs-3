From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: IBus input methods having no effect in GTK2
Date: Sat, 19 Dec 2015 22:30:59 +0000
Message-ID: <11558.c166031071@nixpkgs.nixlore.dev>
In-Reply-To: <11558@nixpkgs.nixlore.dev>
References: <11558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11558#issuecomment-166031071
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the following output:

```
    librt.so.1 => /nix/store/483br9kb3f5igsgmb6aqsjhl2ipj2bxr-glibc-2.21/lib/librt.so.1 (0x00007f0a7dbe7000)
    libgthread-2.0.so.0 => /nix/store/030k372iyg241a706dprvkibc9q8brzn-glib-2.46.2/lib/libgthread-2.0.so.0 (0x00007f0a7cee0000)
    libm.so.6 => /nix/store/483br9kb3f5igsgmb6aqsjhl2ipj2bxr-glibc-2.21/lib/libm.so.6 (0x00007f0a7c02f000)
    libgio-2.0.so.0 => /nix/store/030k372iyg241a706dprvkibc9q8brzn-glib-2.46.2/lib/libgio-2.0.so.0 (0x00007f0a7b7fe000)
    libgmodule-2.0.so.0 => /nix/store/030k372iyg241a706dprvkibc9q8brzn-glib-2.46.2/lib/libgmodule-2.0.so.0 (0x00007f0a7b5fa000)
    libdl.so.2 => /nix/store/483br9kb3f5igsgmb6aqsjhl2ipj2bxr-glibc-2.21/lib/libdl.so.2 (0x00007f0a7b3f6000)
    libresolv.so.2 => /nix/store/483br9kb3f5igsgmb6aqsjhl2ipj2bxr-glibc-2.21/lib/libresolv.so.2 (0x00007f0a7afc6000)
    libgobject-2.0.so.0 => /nix/store/030k372iyg241a706dprvkibc9q8brzn-glib-2.46.2/lib/libgobject-2.0.so.0 (0x00007f0a7ad75000)
    libglib-2.0.so.0 => /nix/store/030k372iyg241a706dprvkibc9q8brzn-glib-2.46.2/lib/libglib-2.0.so.0 (0x00007f0a7a834000)
    libpthread.so.0 => /nix/store/483br9kb3f5igsgmb6aqsjhl2ipj2bxr-glibc-2.21/lib/libpthread.so.0 (0x00007f0a7a617000)
    libc.so.6 => /nix/store/483br9kb3f5igsgmb6aqsjhl2ipj2bxr-glibc-2.21/lib/libc.so.6 (0x00007f0a7a277000)
    /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/lib64/ld-linux-x86-64.so.2 (0x00005579ed57f000)
```

It's completely identical, except for the last line.
