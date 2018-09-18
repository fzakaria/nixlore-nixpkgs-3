From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arelle: fix build, use current python3
Date: Tue, 18 Sep 2018 20:32:10 +0000
Message-ID: <46862.c422542868@nixpkgs.nixlore.dev>
In-Reply-To: <46862@nixpkgs.nixlore.dev>
References: <46862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46862#issuecomment-422542868
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46862&attempt_id=b397a43c-54c5-47e5-88e4-93a0228f7fdc)

Attempted: arelle

Partial log (click to expand)
```
these paths will be fetched (1.38 MiB download, 8.77 MiB unpacked):
  /nix/store/48kfa7i6av3gs37ira847agmz5898izw-python3.6-isodate-0.5.4
  /nix/store/9w422hdngmb005q8pvpgd5127myw8hii-python3.6-tkinter-3.6.6
  /nix/store/i2qrwgwm2p3ld4smrki0chkr6s67h9ds-python3.6-arelle-2017-08-24-2017-08-24
copying path '/nix/store/48kfa7i6av3gs37ira847agmz5898izw-python3.6-isodate-0.5.4' from 'https://cache.nixos.org'...
copying path '/nix/store/9w422hdngmb005q8pvpgd5127myw8hii-python3.6-tkinter-3.6.6' from 'https://cache.nixos.org'...
copying path '/nix/store/i2qrwgwm2p3ld4smrki0chkr6s67h9ds-python3.6-arelle-2017-08-24-2017-08-24' from 'https://cache.nixos.org'...
/nix/store/i2qrwgwm2p3ld4smrki0chkr6s67h9ds-python3.6-arelle-2017-08-24-2017-08-24
```
