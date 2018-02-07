From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] burp 2.0.54 -> 2.1.28 (current stable)
Date: Wed, 07 Feb 2018 01:52:16 +0000
Message-ID: <34680.c363629003@nixpkgs.nixlore.dev>
In-Reply-To: <34680@nixpkgs.nixlore.dev>
References: <34680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34680#issuecomment-363629003
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34680&attempt_id=none)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/y79kczpl58z41vg5v9fjnlq7rqsvp9hz-burp-2.1.28/bin  /nix/store/y79kczpl58z41vg5v9fjnlq7rqsvp9hz-burp-2.1.28/sbin 
patching script interpreter paths in /nix/store/y79kczpl58z41vg5v9fjnlq7rqsvp9hz-burp-2.1.28
/nix/store/y79kczpl58z41vg5v9fjnlq7rqsvp9hz-burp-2.1.28/sbin/burp_ca: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/bash"
/nix/store/y79kczpl58z41vg5v9fjnlq7rqsvp9hz-burp-2.1.28/share/burp/scripts/timer_script: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/bash"
/nix/store/y79kczpl58z41vg5v9fjnlq7rqsvp9hz-burp-2.1.28/share/burp/scripts/ssl_extra_checks_script: interpreter directive changed from "/bin/sh" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/sh"
/nix/store/y79kczpl58z41vg5v9fjnlq7rqsvp9hz-burp-2.1.28/share/burp/scripts/notify_script: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/bash"
/nix/store/y79kczpl58z41vg5v9fjnlq7rqsvp9hz-burp-2.1.28/share/burp/scripts/summary_script: interpreter directive changed from "/bin/sh" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-burp-2.1.28.drv-0 in /nix/store/y79kczpl58z41vg5v9fjnlq7rqsvp9hz-burp-2.1.28...
moving /nix/store/y79kczpl58z41vg5v9fjnlq7rqsvp9hz-burp-2.1.28/sbin/* to /nix/store/y79kczpl58z41vg5v9fjnlq7rqsvp9hz-burp-2.1.28/bin
/nix/store/y79kczpl58z41vg5v9fjnlq7rqsvp9hz-burp-2.1.28
```
