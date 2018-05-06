From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnu-config: Update, allowing hacks to be removed
Date: Sun, 06 May 2018 19:38:36 +0000
Message-ID: <40040.c386907496@nixpkgs.nixlore.dev>
In-Reply-To: <40040@nixpkgs.nixlore.dev>
References: <40040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40040#issuecomment-386907496
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40040&attempt_id=7b691b24-179c-4ed7-accf-0c9183421096)

Attempted: binutils, gnu-config

Partial log (click to expand)
```
                                 Dload  Upload   Total   Spent    Left  Speed
100 44166  100 44166    0     0   479k      0 --:--:-- --:--:-- --:--:--  479k

trying http://git.savannah.gnu.org/cgit/config.git/plain/config.sub?id=b75cdc942a6172f63b34faf642b8c797239f6776
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 36408  100 36408    0     0   790k      0 --:--:-- --:--:-- --:--:--  790k
building '/nix/store/nz02d9q9klqbdiw3wvfqnjq61c6s91kl-gnu-config-2016-12-31.drv'...
/nix/store/8saavdcm9vj4gmp4gvrnhlfd75q8nyas-binutils-wrapper-2.30
/nix/store/gxslhcarmkgcpbw09xadhp96nh1s2c9i-gnu-config-2016-12-31
```
