From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: make hass cloud integration work
Date: Tue, 17 Apr 2018 02:22:54 +0000
Message-ID: <38653.c381809804@nixpkgs.nixlore.dev>
In-Reply-To: <38653@nixpkgs.nixlore.dev>
References: <38653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38653#issuecomment-381809804
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38653&attempt_id=b73e0266-6a8a-4088-8aad-60301f93935a)

Attempted: python2.pkgs.warrant, python3.pkgs.warrant

Partial log (click to expand)
```
copying path '/nix/store/2kmbsr6wldsfg30i9an1ys5i0668nqf3-python3.6-botocore-1.9.3' from 'https://cache.nixos.org'...
copying path '/nix/store/ail234087c4l25jh4n75x7pw51vychsc-python3.6-pyOpenSSL-17.5.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ik38k2jxi7v0snxp1c9kmarbiiirld6y-python3.6-python-jose-2.0.2' from 'https://cache.nixos.org'...
copying path '/nix/store/h9wqi67rw7p3kz2rvm4is4l5w6splmgi-python3.6-urllib3-1.22' from 'https://cache.nixos.org'...
copying path '/nix/store/a7b8wh3f94x58ngs6511ghjbs37linvk-python3.6-s3transfer-0.1.13' from 'https://cache.nixos.org'...
copying path '/nix/store/z9vxblmpzfdxagxyg2i3c0rzxdbixgny-python3.6-boto3-1.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/yrbwn8nzn96pn71sjy846w9d472klrxl-python3.6-requests-2.18.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/gffh8gc0rwxvp92qslqh99g55h33llgc-python3.6-warrant-0.6.1' from 'https://cache.nixos.org'...
/nix/store/d8f0p36ssdi820c27xsh162a803pprqr-python2.7-warrant-0.6.1
/nix/store/gffh8gc0rwxvp92qslqh99g55h33llgc-python3.6-warrant-0.6.1
```
