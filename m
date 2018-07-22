From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme-sh: 2.7.8 -> 2.7.9
Date: Sun, 22 Jul 2018 04:03:49 +0000
Message-ID: <43951.c406839483@nixpkgs.nixlore.dev>
In-Reply-To: <43951@nixpkgs.nixlore.dev>
References: <43951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43951#issuecomment-406839483
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43951&attempt_id=972302f0-d00c-470d-b8e7-c95343313c5a)

Attempted: acme-sh

Partial log (click to expand)
```
/nix/store/0ifz47daqcb1f082j5mqi76vn0dhvabd-acme.sh-2.7.9/libexec/dnsapi/dns_cloudns.sh: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/3swzdhnphnbxjcyx2bkk1gh9k8gi3kl6-bash-4.4-p23/bin/sh"
/nix/store/0ifz47daqcb1f082j5mqi76vn0dhvabd-acme.sh-2.7.9/libexec/dnsapi/dns_cf.sh: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/3swzdhnphnbxjcyx2bkk1gh9k8gi3kl6-bash-4.4-p23/bin/sh"
/nix/store/0ifz47daqcb1f082j5mqi76vn0dhvabd-acme.sh-2.7.9/libexec/dnsapi/dns_aws.sh: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/3swzdhnphnbxjcyx2bkk1gh9k8gi3kl6-bash-4.4-p23/bin/sh"
/nix/store/0ifz47daqcb1f082j5mqi76vn0dhvabd-acme.sh-2.7.9/libexec/dnsapi/dns_ali.sh: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/3swzdhnphnbxjcyx2bkk1gh9k8gi3kl6-bash-4.4-p23/bin/sh"
/nix/store/0ifz47daqcb1f082j5mqi76vn0dhvabd-acme.sh-2.7.9/libexec/dnsapi/dns_ad.sh: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/3swzdhnphnbxjcyx2bkk1gh9k8gi3kl6-bash-4.4-p23/bin/sh"
/nix/store/0ifz47daqcb1f082j5mqi76vn0dhvabd-acme.sh-2.7.9/libexec/deploy/myapi.sh: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/3swzdhnphnbxjcyx2bkk1gh9k8gi3kl6-bash-4.4-p23/bin/sh"
/nix/store/0ifz47daqcb1f082j5mqi76vn0dhvabd-acme.sh-2.7.9/libexec/deploy/kong.sh: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/3swzdhnphnbxjcyx2bkk1gh9k8gi3kl6-bash-4.4-p23/bin/sh"
/nix/store/0ifz47daqcb1f082j5mqi76vn0dhvabd-acme.sh-2.7.9/libexec/acme.sh: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/3swzdhnphnbxjcyx2bkk1gh9k8gi3kl6-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/0ifz47daqcb1f082j5mqi76vn0dhvabd-acme.sh-2.7.9...
/nix/store/0ifz47daqcb1f082j5mqi76vn0dhvabd-acme.sh-2.7.9
```
