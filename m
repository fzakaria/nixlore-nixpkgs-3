From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver: 5.1.0 -> 5.1.1
Date: Mon, 18 Jun 2018 07:51:57 +0000
Message-ID: <42144.c397970504@nixpkgs.nixlore.dev>
In-Reply-To: <42144@nixpkgs.nixlore.dev>
References: <42144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42144#issuecomment-397970504
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42144&attempt_id=be446772-f4df-4c1b-bc20-00b28eaaf60a)

Attempted: dbeaver

Partial log (click to expand)
```
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:--  0:02:08 --:--:--     0curl: (7) Failed to connect to dbeaver.io port 443: Connection timed out
error: cannot download dbeaver-ce-5.1.1-linux.gtk.x86_64.tar.gz from any mirror
builder for '/nix/store/3l92sjn6safwcan8mjigzw0pfz53j5fb-dbeaver-ce-5.1.1-linux.gtk.x86_64.tar.gz.drv' failed with exit code 1
copying path '/nix/store/a2iklx0f3vfzk8sqlixm83zgw69fznkj-gnome-vfs-2.24.4' from 'https://cache.nixos.org'...
copying path '/nix/store/0aigkiir4fh78l43x4jf8qk0k5a8cv85-openjdk-8u172b11-jre' from 'https://cache.nixos.org'...
copying path '/nix/store/mzsi9rc0m7fibkfnzpgq3dly6l44dd1b-openjdk-8u172b11' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/k1c993m6xmndqcd7mfi2v387gp67ri7x-dbeaver-ce-5.1.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/k1c993m6xmndqcd7mfi2v387gp67ri7x-dbeaver-ce-5.1.1.drv' failed
```
