From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt59: darwin compatibility
Date: Mon, 13 Nov 2017 18:56:22 +0000
Message-ID: <31570.r76210675@nixpkgs.nixlore.dev>
In-Reply-To: <31570@nixpkgs.nixlore.dev>
References: <31570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31570#pullrequestreview-76210675
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-linux

```
could not download ‘/nix/store/wg9hblgn2swhg79qn9qa3xq0v735y9d4-xkeyboard-config-2.22’ from any binary cache
fetching path ‘/nix/store/j4rjrn15yrcybw1yj4iqmqym7srl9cw0-dns-root-data-2017-10-24’ failed with exit code 1
fetching path ‘/nix/store/wg9hblgn2swhg79qn9qa3xq0v735y9d4-xkeyboard-config-2.22’ failed with exit code 1
error: creating directory ‘/nix/store/mjx71lmnlf4psm9942djjcd8b56hyk8b-glibc-2.26-75’: No space left on device

  0 5521k    0 48800    0     0  48800      0  0:01:55 --:--:--  0:01:55  189k
curl: (23) Failed writing body (334 != 16366)
download of ‘https://cache.nixos.org/nar/1lci8777y3gy9pm2ydhzpadjra48l04sr8r9i7azx2d1vpi8gyxk.nar.xz’ failed: No such file or directory
could not download ‘/nix/store/mjx71lmnlf4psm9942djjcd8b56hyk8b-glibc-2.26-75’ from any binary cache
fetching path ‘/nix/store/mjx71lmnlf4psm9942djjcd8b56hyk8b-glibc-2.26-75’ failed with exit code 1
error: build of ‘/nix/store/smsqqpsmk6jfc5d1iyzklb9r2av1hyz6-qtbase-5.9.1.drv’ failed
```
