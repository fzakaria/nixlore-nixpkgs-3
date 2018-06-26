From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phonon-backend-vlc: use qt5 by default
Date: Tue, 26 Jun 2018 15:56:33 +0000
Message-ID: <42586.c400364216@nixpkgs.nixlore.dev>
In-Reply-To: <42586@nixpkgs.nixlore.dev>
References: <42586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42586#issuecomment-400364216
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42586&attempt_id=50b07816-c435-4aea-96fa-00f5973f5ec5)

Attempted: phonon-backend-vlc

The following builds were skipped because they don't evaluate on x86_64-linux: tomahawk

Partial log (click to expand)
```
  /nix/store/by6ig6vbh5mxi0c1vn0di8yzdbjw8cp1-phonon-qt4-4.10.1
  /nix/store/hyzrxs72s2jm8yrv4s5b1vqh9xhz7xbg-qt-4.8.7
  /nix/store/n24l6mq9sp8ihr74v50gcjwimbyc94dk-phonon-backend-vlc-qt4-0.10.1
  /nix/store/q4rp5lgzhxwvh1bd43dvjpmlm0vmhnwa-gst-plugins-base-0.10.36
copying path '/nix/store/05qw4g70cm9crmcjy40qx4kac5add2kb-gstreamer-0.10.36' from 'https://cache.nixos.org'...
copying path '/nix/store/q4rp5lgzhxwvh1bd43dvjpmlm0vmhnwa-gst-plugins-base-0.10.36' from 'https://cache.nixos.org'...
copying path '/nix/store/hyzrxs72s2jm8yrv4s5b1vqh9xhz7xbg-qt-4.8.7' from 'https://cache.nixos.org'...
copying path '/nix/store/by6ig6vbh5mxi0c1vn0di8yzdbjw8cp1-phonon-qt4-4.10.1' from 'https://cache.nixos.org'...
copying path '/nix/store/n24l6mq9sp8ihr74v50gcjwimbyc94dk-phonon-backend-vlc-qt4-0.10.1' from 'https://cache.nixos.org'...
/nix/store/n24l6mq9sp8ihr74v50gcjwimbyc94dk-phonon-backend-vlc-qt4-0.10.1
```
