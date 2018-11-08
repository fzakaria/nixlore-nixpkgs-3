From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vips: 8.7.0 -> 8.7.1
Date: Thu, 08 Nov 2018 18:08:05 +0000
Message-ID: <49923.c437099596@nixpkgs.nixlore.dev>
In-Reply-To: <49923@nixpkgs.nixlore.dev>
References: <49923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49923#issuecomment-437099596
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49923&attempt_id=126eea92-31df-4e77-974d-533a7b98ea4b)

Attempted: vips

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/n5mwk0wysmjnsgbqhmd51y7k2hrcv4bf-vips-8.7.1
/nix/store/n5mwk0wysmjnsgbqhmd51y7k2hrcv4bf-vips-8.7.1/bin/vips-8.7: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
/nix/store/n5mwk0wysmjnsgbqhmd51y7k2hrcv4bf-vips-8.7.1/bin/vipsprofile: interpreter directive changed from "/usr/bin/python2" to "/nix/store/74b1xd5srd6ja54xwznvbrd5hcfl6k1n-python-2.7.15/bin/python2"
/nix/store/n5mwk0wysmjnsgbqhmd51y7k2hrcv4bf-vips-8.7.1/bin/batch_crop: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/n5mwk0wysmjnsgbqhmd51y7k2hrcv4bf-vips-8.7.1/bin/batch_rubber_sheet: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/n5mwk0wysmjnsgbqhmd51y7k2hrcv4bf-vips-8.7.1/bin/batch_image_convert: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/n5mwk0wysmjnsgbqhmd51y7k2hrcv4bf-vips-8.7.1/bin/shrink_width: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/n5mwk0wysmjnsgbqhmd51y7k2hrcv4bf-vips-8.7.1/bin/light_correct: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/n5mwk0wysmjnsgbqhmd51y7k2hrcv4bf-vips-8.7.1...
/nix/store/n5mwk0wysmjnsgbqhmd51y7k2hrcv4bf-vips-8.7.1
```
