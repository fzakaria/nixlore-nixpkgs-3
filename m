From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sg3_utils: 1.42 -> 1.44
Date: Thu, 20 Sep 2018 11:46:41 +0000
Message-ID: <46962.c423153479@nixpkgs.nixlore.dev>
In-Reply-To: <46962@nixpkgs.nixlore.dev>
References: <46962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46962#issuecomment-423153479
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46962&attempt_id=6c4b1b95-6da1-4415-94ec-8a8e4f7e7460)

Attempted: sg3_utils

Partial log (click to expand)
```
/nix/store/8q12hj6vp11vfw7fa8mb2wgxqlgkj1hn-sg3_utils-1.44/bin/scsi_temperature: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/8q12hj6vp11vfw7fa8mb2wgxqlgkj1hn-sg3_utils-1.44/bin/scsi_stop: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/8q12hj6vp11vfw7fa8mb2wgxqlgkj1hn-sg3_utils-1.44/bin/scsi_start: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/8q12hj6vp11vfw7fa8mb2wgxqlgkj1hn-sg3_utils-1.44/bin/scsi_satl: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/8q12hj6vp11vfw7fa8mb2wgxqlgkj1hn-sg3_utils-1.44/bin/scsi_ready: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/8q12hj6vp11vfw7fa8mb2wgxqlgkj1hn-sg3_utils-1.44/bin/scsi_readcap: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/8q12hj6vp11vfw7fa8mb2wgxqlgkj1hn-sg3_utils-1.44/bin/scsi_mandat: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/8q12hj6vp11vfw7fa8mb2wgxqlgkj1hn-sg3_utils-1.44/bin/scsi_logging_level: interpreter directive changed from " /bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/8q12hj6vp11vfw7fa8mb2wgxqlgkj1hn-sg3_utils-1.44...
/nix/store/8q12hj6vp11vfw7fa8mb2wgxqlgkj1hn-sg3_utils-1.44
```
