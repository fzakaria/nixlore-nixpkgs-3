From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: fix file dialog crash
Date: Fri, 16 Nov 2018 16:45:06 +0000
Message-ID: <50450.c439453601@nixpkgs.nixlore.dev>
In-Reply-To: <50450@nixpkgs.nixlore.dev>
References: <50450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50450#issuecomment-439453601
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what you're referring to? That directory has a whole bunch more files (`total 193840`), among them a `brave-browser` script. Did your build go wrong? I'm rather confused.

 the whole output
<pre>`
[adrian@bismuth:/nix/store]$ ls -la /nix/store/ibhnf66bx7z3vqc223j9yg0b9mx2x7q3-brave/opt/brave.com/brave/
total 193840
dr-xr-xr-x 7 root root         0 Jan  1  1970 .
dr-xr-xr-x 3 root root         0 Jan  1  1970 ..
-r-xr-xr-x 3 root root 156069464 Jan  1  1970 brave
-r--r--r-- 8 root root      7870 Jan  1  1970 brave_100_percent.pak
-r--r--r-- 8 root root     19561 Jan  1  1970 brave_200_percent.pak
-r-xr-xr-x 3 root root      1928 Jan  1  1970 brave-browser
-r--r--r-- 8 root root  15477886 Jan  1  1970 brave_resources.pak
-r-xr-xr-x 8 root root    204416 Jan  1  1970 brave-sandbox
-r--r--r-- 8 root root    928381 Jan  1  1970 chrome_100_percent.pak
-r--r--r-- 8 root root   1269854 Jan  1  1970 chrome_200_percent.pak
dr-xr-xr-x 2 root root         0 Jan  1  1970 cron
-r--r--r-- 2 root root       690 Jan  1  1970 default-app-block
-r--r--r-- 8 root root  10218336 Jan  1  1970 icudtl.dat
dr-xr-xr-x 2 root root         0 Jan  1  1970 locales
dr-xr-xr-x 2 root root         0 Jan  1  1970 MEIPreload
-r--r--r-- 9 root root    113450 Jan  1  1970 natives_blob.bin
-r--r--r-- 8 root root      9427 Jan  1  1970 product_logo_128.png
-r--r--r-- 8 root root       668 Jan  1  1970 product_logo_16.png
-r--r--r-- 8 root root      1003 Jan  1  1970 product_logo_22.png
-r--r--r-- 8 root root      1137 Jan  1  1970 product_logo_24.png
-r--r--r-- 8 root root     25383 Jan  1  1970 product_logo_256.png
-r--r--r-- 8 root root      1617 Jan  1  1970 product_logo_32.png
-r--r--r-- 8 root root      4852 Jan  1  1970 product_logo_32.xpm
-r--r--r-- 8 root root      2739 Jan  1  1970 product_logo_48.png
-r--r--r-- 8 root root      3900 Jan  1  1970 product_logo_64.png
dr-xr-xr-x 4 root root         0 Jan  1  1970 resources
-r--r--r-- 8 root root  13039712 Jan  1  1970 resources.pak
dr-xr-xr-x 2 root root         0 Jan  1  1970 swiftshader
-r--r--r-- 8 root root   1036884 Jan  1  1970 v8_context_snapshot.bin
lrwxrwxrwx 3 root root        72 Jan  1  1970 xdg-mime -> /nix/store/zixfj1njqbb08zdgq955wyy85dp7kba9-xdg-utils-1.1.3/bin/xdg-mime
lrwxrwxrwx 3 root root        76 Jan  1  1970 xdg-settings -> /nix/store/zixfj1njqbb08zdgq955wyy85dp7kba9-xdg-utils-1.1.3/bin/xdg-settings
`</pre>
