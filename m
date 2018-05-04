From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.yowsup: 2.5.2 -> 2.5.7
Date: Fri, 04 May 2018 21:00:29 +0000
Message-ID: <39926.c386733239@nixpkgs.nixlore.dev>
In-Reply-To: <39926@nixpkgs.nixlore.dev>
References: <39926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39926#issuecomment-386733239
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39926&attempt_id=f17894f1-f14f-4bb0-be2d-d68a10593e5e)

Attempted: python3.pkgs.yowsup

The following builds were skipped because they don't evaluate on aarch64-linux: python2.pkgs.yowsup

Partial log (click to expand)
```
yowsup/layers/protocol_profiles/protocolentities/test_iq_status_set.py . [ 95%]
.                                                                        [ 96%]
yowsup/layers/protocol_profiles/protocolentities/test_iq_unregister.py . [ 97%]
.                                                                        [ 98%]
yowsup/layers/protocol_receipts/protocolentities/test_receipt_incoming.py . [ 99%]
                                                                         [ 99%]
yowsup/layers/protocol_receipts/protocolentities/test_receipt_outgoing.py . [100%]

========================== 124 passed in 4.91 seconds ==========================
/nix/store/vlikb0pakx9g7r8gm7fjqal77l7w66kp-python3.6-yowsup-2.5.7
```
