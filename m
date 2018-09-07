From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kipi-plugins: 5.2.0 -> 5.9.0
Date: Fri, 07 Sep 2018 02:47:52 +0000
Message-ID: <46264.c419304336@nixpkgs.nixlore.dev>
In-Reply-To: <46264@nixpkgs.nixlore.dev>
References: <46264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46264#issuecomment-419304336
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46264&attempt_id=1fb354a6-6c3c-4fd5-9df7-42da7e92ef6c)

Attempted: kipi-plugins

Partial log (click to expand)
```
shrinking /nix/store/y6rnzqdr058cgda943d3yla1rs3lddfb-kipi-plugins-5.9.0/lib/qt-5.11/plugins/kipiplugin_facebook.so
shrinking /nix/store/y6rnzqdr058cgda943d3yla1rs3lddfb-kipi-plugins-5.9.0/lib/qt-5.11/plugins/kipiplugin_dropbox.so
shrinking /nix/store/y6rnzqdr058cgda943d3yla1rs3lddfb-kipi-plugins-5.9.0/lib/qt-5.11/plugins/kipiplugin_flickr.so
shrinking /nix/store/y6rnzqdr058cgda943d3yla1rs3lddfb-kipi-plugins-5.9.0/lib/libKF5kipiplugins.so.5.9.0
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y6rnzqdr058cgda943d3yla1rs3lddfb-kipi-plugins-5.9.0/lib
patching script interpreter paths in /nix/store/y6rnzqdr058cgda943d3yla1rs3lddfb-kipi-plugins-5.9.0
checking for references to /build in /nix/store/y6rnzqdr058cgda943d3yla1rs3lddfb-kipi-plugins-5.9.0...
postPatchMkspecs
/nix/store/y6rnzqdr058cgda943d3yla1rs3lddfb-kipi-plugins-5.9.0
```
