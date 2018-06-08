From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] burp: 2.1.32 -> 2.2.4
Date: Fri, 08 Jun 2018 18:33:02 +0000
Message-ID: <41721.c395849728@nixpkgs.nixlore.dev>
In-Reply-To: <41721@nixpkgs.nixlore.dev>
References: <41721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41721#issuecomment-395849728
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41721&attempt_id=8451251b-5a41-46aa-a296-c537cfec0e06)

Attempted: burp

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/i0y9xzbnb96za235kvfcwkxpiwknlq2i-burp-2.2.4
/nix/store/i0y9xzbnb96za235kvfcwkxpiwknlq2i-burp-2.2.4/sbin/burp_ca: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/i0y9xzbnb96za235kvfcwkxpiwknlq2i-burp-2.2.4/share/burp/scripts/summary_script: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/i0y9xzbnb96za235kvfcwkxpiwknlq2i-burp-2.2.4/share/burp/scripts/backup_tool_script: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/i0y9xzbnb96za235kvfcwkxpiwknlq2i-burp-2.2.4/share/burp/scripts/timer_script: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/i0y9xzbnb96za235kvfcwkxpiwknlq2i-burp-2.2.4/share/burp/scripts/notify_script: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/i0y9xzbnb96za235kvfcwkxpiwknlq2i-burp-2.2.4/share/burp/scripts/ssl_extra_checks_script: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/i0y9xzbnb96za235kvfcwkxpiwknlq2i-burp-2.2.4...
moving /nix/store/i0y9xzbnb96za235kvfcwkxpiwknlq2i-burp-2.2.4/sbin/* to /nix/store/i0y9xzbnb96za235kvfcwkxpiwknlq2i-burp-2.2.4/bin
/nix/store/i0y9xzbnb96za235kvfcwkxpiwknlq2i-burp-2.2.4
```
