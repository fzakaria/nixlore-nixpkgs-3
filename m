From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5: fix cmake cleanup on darwin
Date: Sat, 04 Nov 2017 15:49:36 +0000
Message-ID: <31213.r74258536@nixpkgs.nixlore.dev>
In-Reply-To: <31213@nixpkgs.nixlore.dev>
References: <31213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31213#pullrequestreview-74258536
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Success for system: x86_64-darwin

```
/nix/store/sdkp97xid0ca22np8lqcsrf86fvm3350-pcl-1.8.1/lib/libpcl_segmentation.1.8.1.dylib: fixing dylib
/nix/store/sdkp97xid0ca22np8lqcsrf86fvm3350-pcl-1.8.1/lib/libpcl_stereo.1.8.1.dylib: fixing dylib
/nix/store/sdkp97xid0ca22np8lqcsrf86fvm3350-pcl-1.8.1/lib/libpcl_surface.1.8.1.dylib: fixing dylib
/nix/store/sdkp97xid0ca22np8lqcsrf86fvm3350-pcl-1.8.1/lib/libpcl_tracking.1.8.1.dylib: fixing dylib
/nix/store/sdkp97xid0ca22np8lqcsrf86fvm3350-pcl-1.8.1/lib/libpcl_visualization.1.8.1.dylib: fixing dylib
stripping (with flags -S) in /nix/store/sdkp97xid0ca22np8lqcsrf86fvm3350-pcl-1.8.1/lib  /nix/store/sdkp97xid0ca22np8lqcsrf86fvm3350-pcl-1.8.1/bin
patching script interpreter paths in /nix/store/sdkp97xid0ca22np8lqcsrf86fvm3350-pcl-1.8.1
copying 1 paths...
copying path '/nix/store/sdkp97xid0ca22np8lqcsrf86fvm3350-pcl-1.8.1'...
/nix/store/sdkp97xid0ca22np8lqcsrf86fvm3350-pcl-1.8.1
```

Reviewed-by: GrahamcOfBorg <GrahamcOfBorg@users.noreply.github.com>
