From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rspamd: worker configuration, socket activation and tests
Date: Wed, 07 Feb 2018 09:31:10 +0000
Message-ID: <34562.c363709439@nixpkgs.nixlore.dev>
In-Reply-To: <34562@nixpkgs.nixlore.dev>
References: <34562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34562#issuecomment-363709439
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34562&attempt_id=none)

Partial log (click to expand)
```
trace: warning: The option `services.rspamd.bindUISocket' defined in `<unknown-file>' has been renamed to `services.rspamd.workers.controller.bindSockets'.
trace: warning: The option `services.rspamd.bindSocket' defined in `<unknown-file>' has been renamed to `services.rspamd.workers.normal.bindSockets'.
error: attribute ‘socketActivated’ in selection path ‘tests.rspamd.socketActivated.x86_64-linux’ not found
```
