From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: Hollow Knight freezes
Date: Sat, 24 Feb 2018 12:02:45 +0000
Message-ID: <35453.c368223704@nixpkgs.nixlore.dev>
In-Reply-To: <35453@nixpkgs.nixlore.dev>
References: <35453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35453#issuecomment-368223704
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have the steam version but I suppose the linked libraries are the same.
In that case `libvdpau.so.1` and `libva-x11.so.1` are not needed by Hollow Knight. It has the usual dependecies of a Unity game:

	libdl.so.2 
	libpthread.so.0 
	librt.so.1 
	libGL.so.1 
	libX11.so.6 
	libXcursor.so.1 
	libXrandr.so.2 
	libstdc++.so.6 
	libm.so.6 
	libgcc_s.so.1 
	libc.so.6 
	/lib64/ld-linux-x86-64.so.2 
	libz.so.1 
	libexpat.so.1 
	libxcb-dri3.so.0 
	libxcb-xfixes.so.0 
	libxcb-present.so.0 
	libxcb-sync.so.1 
	libxshmfence.so.1 
	libglapi.so.0 
	libXdamage.so.1 
	libXfixes.so.3 
	libX11-xcb.so.1 
	libxcb-glx.so.0 
	libxcb-dri2.so.0 
	libXxf86vm.so.1 
	libXext.so.6 
	libxcb.so.1 
	libXau.so.6 
	libXdmcp.so.6 
	libdrm.so.2 
	libXrender.so.1
