From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg{,-full}: 3.4.3 -> 3.4.4 (18.03 backport)
Date: Sat, 04 Aug 2018 10:13:39 +0000
Message-ID: <44448.c410438927@nixpkgs.nixlore.dev>
In-Reply-To: <44448@nixpkgs.nixlore.dev>
References: <44448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44448#issuecomment-410438927
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44448&attempt_id=bfabff35-024e-4d72-8293-f1839f2c602c)

Attempted: ffmpeg

Partial log (click to expand)
```
find: '/nix/store/7iipb0q2nmxdmrf64cickp54svipvv26-ffmpeg-3.4.4-doc': No such file or directory
find: '/nix/store/7iipb0q2nmxdmrf64cickp54svipvv26-ffmpeg-3.4.4-doc': No such file or directory
find: '/nix/store/7iipb0q2nmxdmrf64cickp54svipvv26-ffmpeg-3.4.4-doc': No such file or directory
find: '/nix/store/7iipb0q2nmxdmrf64cickp54svipvv26-ffmpeg-3.4.4-doc': No such file or directory
find: '/nix/store/7iipb0q2nmxdmrf64cickp54svipvv26-ffmpeg-3.4.4-doc': No such file or directory
Moving /nix/store/9v67jb67icfsafd8rs735d2ban2n7m54-ffmpeg-3.4.4/bin to /nix/store/lm8xg4dl4qp1ynsfdxqik72ykm9yn5sk-ffmpeg-3.4.4-bin/bin
rmdir: failed to remove '/nix/store/9v67jb67icfsafd8rs735d2ban2n7m54-ffmpeg-3.4.4': Directory not empty
Moving /nix/store/9v67jb67icfsafd8rs735d2ban2n7m54-ffmpeg-3.4.4/share/ffmpeg/examples to /nix/store/7iipb0q2nmxdmrf64cickp54svipvv26-ffmpeg-3.4.4-doc/share/ffmpeg/examples
rmdir: failed to remove '/nix/store/9v67jb67icfsafd8rs735d2ban2n7m54-ffmpeg-3.4.4/share/ffmpeg': Directory not empty
/nix/store/lm8xg4dl4qp1ynsfdxqik72ykm9yn5sk-ffmpeg-3.4.4-bin
```
