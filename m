From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtensorflow: 1.9.0 -> 1.10.0
Date: Fri, 24 Aug 2018 09:44:55 +0000
Message-ID: <45564.c415709634@nixpkgs.nixlore.dev>
In-Reply-To: <45564@nixpkgs.nixlore.dev>
References: <45564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45564#issuecomment-415709634
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45564&attempt_id=643f230c-b204-4b3f-bfe7-5ddf9245a31e)

Attempted: libtensorflow

Partial log (click to expand)
```
  /nix/store/adp4478ziy74k3sv8y840qivvpgck8sh-libtensorflow-1.10.0.drv
building '/nix/store/x5nxcgwwwrq4np4y32jyggwvb95pk5ds-libtensorflow-cpu-darwin-x86_64-1.10.0.tar.gz.drv'...

trying https://storage.googleapis.com/tensorflow/libtensorflow/libtensorflow-cpu-darwin-x86_64-1.10.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 21.5M  100 21.5M    0     0  20.3M      0  0:00:01  0:00:01 --:--:-- 20.3M
fixed-output derivation produced path '/nix/store/44kdvchgkq3sbzwsvnp6lwq2bri93gxi-libtensorflow-cpu-darwin-x86_64-1.10.0.tar.gz' with sha256 hash '11p0f77m4wycpc024mh7jx0kbdhgm0wp6ir6dsa8lkcpdb59bn59' instead of the expected hash '1qj0v1706w6mczycdsh38h2glyv5d25v62kdn98wxd5rw8f9v657'
cannot build derivation '/nix/store/adp4478ziy74k3sv8y840qivvpgck8sh-libtensorflow-1.10.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/adp4478ziy74k3sv8y840qivvpgck8sh-libtensorflow-1.10.0.drv' failed
```
