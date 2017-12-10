From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: 6.9.9-23 -> 6.9.9-26
Date: Sun, 10 Dec 2017 21:56:12 +0000
Message-ID: <32343.r82364018@nixpkgs.nixlore.dev>
In-Reply-To: <32343@nixpkgs.nixlore.dev>
References: <32343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32343#pullrequestreview-82364018
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
copying path '/nix/store/bdvlzp5kai64gs4g86am1nz3mwll51rs-openexr-2.2.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/knc0hiahicazwyc30vmacqgydvzzcvym-openjpeg-2.3.0-dev' from 'https://cache.nixos.org'...

trying https://www.imagemagick.org/download/releases/ImageMagick-6.9.9-26.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
copying path '/nix/store/y6qd1vpqp9xnw09g05gdarfy2gc1491x-openexr-2.2.0-dev' from 'https://cache.nixos.org'...
100 8593k  100 8593k    0     0  4296k      0  0:00:02  0:00:02 --:--:-- 3392k
pre-build hook...
error: serialised integer 6999292150276517440 is too large for type 'j'
```
