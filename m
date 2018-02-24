From: "plchldr" <plchldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: Hollow Knight freezes
Date: Sat, 24 Feb 2018 12:49:59 +0000
Message-ID: <35453.c368226356@nixpkgs.nixlore.dev>
In-Reply-To: <35453@nixpkgs.nixlore.dev>
References: <35453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35453#issuecomment-368226356
X-GitHub-Login: plchldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
>ldd hollow_knight.x86_64
	linux-vdso.so.1 (0x00007ffd55bcf000)
	libdl.so.2 => /nix/store/d54amiggq6bw23jw6mdsgamvs6v1g3bh-glibc-2.25-123/lib/libdl.so.2 (0x00007fdd17c69000)
	libpthread.so.0 => /nix/store/d54amiggq6bw23jw6mdsgamvs6v1g3bh-glibc-2.25-123/lib/libpthread.so.0 (0x00007fdd17a4b000)
	librt.so.1 => /nix/store/d54amiggq6bw23jw6mdsgamvs6v1g3bh-glibc-2.25-123/lib/librt.so.1 (0x00007fdd17843000)
	libGL.so.1 => /run/opengl-driver/lib/libGL.so.1 (0x00007fdd175d1000)
	libX11.so.6 => not found
	libXcursor.so.1 => not found
	libXrandr.so.2 => not found
	libstdc++.so.6 => not found
	libm.so.6 => /nix/store/d54amiggq6bw23jw6mdsgamvs6v1g3bh-glibc-2.25-123/lib/libm.so.6 (0x00007fdd172be000)
	libgcc_s.so.1 => /nix/store/d54amiggq6bw23jw6mdsgamvs6v1g3bh-glibc-2.25-123/lib/libgcc_s.so.1 (0x00007fdd170a8000)
	libc.so.6 => /nix/store/d54amiggq6bw23jw6mdsgamvs6v1g3bh-glibc-2.25-123/lib/libc.so.6 (0x00007fdd16d08000)
	/lib64/ld-linux-x86-64.so.2 => /nix/store/d54amiggq6bw23jw6mdsgamvs6v1g3bh-glibc-2.25-123/lib64/ld-linux-x86-64.so.2 (0x00007fdd17e6d000)
	libexpat.so.1 => /nix/store/0h1myzfdpl0c4wk2ri02imr588bhl1x3-expat-2.2.4/lib/libexpat.so.1 (0x00007fdd16add000)
	libxcb-dri3.so.0 => /nix/store/xqxn4fnasach6dxb72331z206m134mm1-libxcb-1.12/lib/libxcb-dri3.so.0 (0x00007fdd168da000)
	libxcb-xfixes.so.0 => /nix/store/xqxn4fnasach6dxb72331z206m134mm1-libxcb-1.12/lib/libxcb-xfixes.so.0 (0x00007fdd166d2000)
	libxcb-present.so.0 => /nix/store/xqxn4fnasach6dxb72331z206m134mm1-libxcb-1.12/lib/libxcb-present.so.0 (0x00007fdd164cf000)
	libxcb-sync.so.1 => /nix/store/xqxn4fnasach6dxb72331z206m134mm1-libxcb-1.12/lib/libxcb-sync.so.1 (0x00007fdd162c8000)
	libxshmfence.so.1 => /nix/store/d4wyqrv573ma62q34r8qq875g76d63ws-libxshmfence-1.2/lib/libxshmfence.so.1 (0x00007fdd160c5000)
	libglapi.so.0 => /run/opengl-driver/lib/libglapi.so.0 (0x00007fdd15e95000)
	libXdamage.so.1 => /nix/store/cwhmmif7y0gzbh7h49vhcc3n07jrx4ix-libXdamage-1.1.4/lib/libXdamage.so.1 (0x00007fdd15c92000)
	libXfixes.so.3 => /nix/store/vpfdh63rmra0b0s2k2wdyv7gcnj16a8n-libXfixes-5.0.2/lib/libXfixes.so.3 (0x00007fdd15a8c000)
	libX11-xcb.so.1 => /nix/store/1yd9g0wl9qgf2iysxizwxn7k936jv439-libX11-1.6.5/lib/libX11-xcb.so.1 (0x00007fdd1588a000)
	libxcb-glx.so.0 => /nix/store/xqxn4fnasach6dxb72331z206m134mm1-libxcb-1.12/lib/libxcb-glx.so.0 (0x00007fdd1566f000)
	libxcb-dri2.so.0 => /nix/store/xqxn4fnasach6dxb72331z206m134mm1-libxcb-1.12/lib/libxcb-dri2.so.0 (0x00007fdd1546a000)
	libXxf86vm.so.1 => /nix/store/cnkaxmilx6kyff99n6fpz8gdzd4i7s5w-libXxf86vm-1.1.4/lib/libXxf86vm.so.1 (0x00007fdd15264000)
	libXext.so.6 => /nix/store/8gdmkr38zjc7vgcigh1laiq98a12cy3d-libXext-1.3.3/lib/libXext.so.6 (0x00007fdd15052000)
	libX11.so.6 => /nix/store/1yd9g0wl9qgf2iysxizwxn7k936jv439-libX11-1.6.5/lib/libX11.so.6 (0x00007fdd14d12000)
	libxcb.so.1 => /nix/store/xqxn4fnasach6dxb72331z206m134mm1-libxcb-1.12/lib/libxcb.so.1 (0x00007fdd14ae9000)
	libXau.so.6 => /nix/store/z7vj2hha5ikgcmf36y0vp65vqw6j4j82-libXau-1.0.8/lib/libXau.so.6 (0x00007fdd148e5000)
	libXdmcp.so.6 => /nix/store/dpi423sc05rzpa7l2h51mcahfkzr4v1z-libXdmcp-1.1.2/lib/libXdmcp.so.6 (0x00007fdd146df000)
	libdrm.so.2 => /nix/store/7zgz3gw1f2r9kbhxfm25rklg52f17q1m-libdrm-2.4.83/lib/libdrm.so.2 (0x00007fdd144cd000)
```
That looks quite different. Those two libs are required for launching Steam, which is then still broken. You gave me an idea though:
```
nix-shell -p "(pkgs.steam.override{nativeOnly=true;}).run" --run "steam-run ./hollow_knight.x86_64"
```
works! It isn't all that nice, but at least something. I just wonder where the actual problem lies ..
