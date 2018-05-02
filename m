From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 1.7.1 -> 1.8.0
Date: Wed, 02 May 2018 19:09:20 +0000
Message-ID: <39731.c386087735@nixpkgs.nixlore.dev>
In-Reply-To: <39731@nixpkgs.nixlore.dev>
References: <39731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39731#issuecomment-386087735
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your contribution. I was about to merge this but unfortunately it seems like upstream modified the release tag...:
```
these derivations will be built:
  /nix/store/nn8ncqsqilim692gi4jkf2d58d0pnrad-signal-desktop_1.8.0_amd64.deb.drv
  /nix/store/w6vhm2nqdhz1kidyk6ih8q6zc9b4irwh-signal-desktop-1.8.0.drv
building '/nix/store/nn8ncqsqilim692gi4jkf2d58d0pnrad-signal-desktop_1.8.0_amd64.deb.drv'...

trying https://updates.signal.org/desktop/apt/pool/main/s/signal-desktop/signal-desktop_1.8.0_amd64.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 61.5M  100 61.5M    0     0  22.8M      0  0:00:02  0:00:02 --:--:-- 22.8M
fixed-output derivation produced path '/nix/store/lgimrkx65qan4f3999ybvz5g3bcrc66q-signal-desktop_1.8.0_amd64.deb' with sha256 hash '1mnikq0ii7ngcwmna360y3ah93wq67wfvij3rx8p1rmvln346vv3' instead of the expected hash '1s93cks25g5fj9i3qfnbk9i7ak7cld4qpk4as6xkcfp90d4xd1sf'
cannot build derivation '/nix/store/w6vhm2nqdhz1kidyk6ih8q6zc9b4irwh-signal-desktop-1.8.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/w6vhm2nqdhz1kidyk6ih8q6zc9b4irwh-signal-desktop-1.8.0.drv' failed
```

So I've decided to update it directly to 1.9.0 in 1095c414a67f129b01a3a86237fdd67c42fe1016.
