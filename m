From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.libusb1: Fix darwin build
Date: Sun, 09 Sep 2018 19:43:02 +0000
Message-ID: <46440.c419739819@nixpkgs.nixlore.dev>
In-Reply-To: <46440@nixpkgs.nixlore.dev>
References: <46440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46440#issuecomment-419739819
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46440&attempt_id=65baf276-f0c9-48c6-b5ac-c42517c639f7)

Attempted: python27Packages.libusb1, python36Packages.libusb1

Partial log (click to expand)
```
these paths will be fetched (0.11 MiB download, 0.58 MiB unpacked):
  /nix/store/1bljnk6gwzhkmiin6l54v451f0jxynzv-python3.6-libusb1-1.6.6
  /nix/store/l91306r0mzfcxnsrwrpflsi12y7cr874-python2.7-libusb1-1.6.6
copying path '/nix/store/l91306r0mzfcxnsrwrpflsi12y7cr874-python2.7-libusb1-1.6.6' from 'https://cache.nixos.org'...
copying path '/nix/store/1bljnk6gwzhkmiin6l54v451f0jxynzv-python3.6-libusb1-1.6.6' from 'https://cache.nixos.org'...
/nix/store/l91306r0mzfcxnsrwrpflsi12y7cr874-python2.7-libusb1-1.6.6
/nix/store/1bljnk6gwzhkmiin6l54v451f0jxynzv-python3.6-libusb1-1.6.6
```
