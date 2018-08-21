From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vips: Add darwin support
Date: Tue, 21 Aug 2018 08:19:19 +0000
Message-ID: <45420.c414591579@nixpkgs.nixlore.dev>
In-Reply-To: <45420@nixpkgs.nixlore.dev>
References: <45420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45420#issuecomment-414591579
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45420&attempt_id=84619b89-18d8-44e0-8075-b468d2c48b21)

Attempted: vips

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/05qqjrm5zcqqlh22020ly7b5h2ajphmk-vips-8.6.5
/nix/store/05qqjrm5zcqqlh22020ly7b5h2ajphmk-vips-8.6.5/bin/batch_rubber_sheet: interpreter directive changed from "/bin/sh" to "/nix/store/79b6s2wql94lwk8dyib2jc4fq8ixl13f-bash-4.4-p23/bin/sh"
/nix/store/05qqjrm5zcqqlh22020ly7b5h2ajphmk-vips-8.6.5/bin/vipsprofile: interpreter directive changed from "/usr/bin/python2" to "/nix/store/f01rhaxdfip9c49k4mhfjgfrwl5lcamn-python-2.7.15/bin/python2"
/nix/store/05qqjrm5zcqqlh22020ly7b5h2ajphmk-vips-8.6.5/bin/batch_crop: interpreter directive changed from "/bin/sh" to "/nix/store/79b6s2wql94lwk8dyib2jc4fq8ixl13f-bash-4.4-p23/bin/sh"
/nix/store/05qqjrm5zcqqlh22020ly7b5h2ajphmk-vips-8.6.5/bin/batch_image_convert: interpreter directive changed from "/bin/sh" to "/nix/store/79b6s2wql94lwk8dyib2jc4fq8ixl13f-bash-4.4-p23/bin/sh"
/nix/store/05qqjrm5zcqqlh22020ly7b5h2ajphmk-vips-8.6.5/bin/shrink_width: interpreter directive changed from "/bin/sh" to "/nix/store/79b6s2wql94lwk8dyib2jc4fq8ixl13f-bash-4.4-p23/bin/sh"
/nix/store/05qqjrm5zcqqlh22020ly7b5h2ajphmk-vips-8.6.5/bin/vips-8.6: interpreter directive changed from "/bin/bash" to "/nix/store/79b6s2wql94lwk8dyib2jc4fq8ixl13f-bash-4.4-p23/bin/bash"
/nix/store/05qqjrm5zcqqlh22020ly7b5h2ajphmk-vips-8.6.5/bin/light_correct: interpreter directive changed from "/bin/sh" to "/nix/store/79b6s2wql94lwk8dyib2jc4fq8ixl13f-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/05qqjrm5zcqqlh22020ly7b5h2ajphmk-vips-8.6.5...
/nix/store/05qqjrm5zcqqlh22020ly7b5h2ajphmk-vips-8.6.5
```
