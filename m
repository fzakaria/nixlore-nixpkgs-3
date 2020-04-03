From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 B+ doesn't boot on kernel 5.4.23
Date: Fri, 03 Apr 2020 18:38:45 +0000
Message-ID: <82455.c608598124@nixpkgs.nixlore.dev>
In-Reply-To: <82455@nixpkgs.nixlore.dev>
References: <82455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82455#issuecomment-608598124
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only if it is from an update on a system using an older u-boot release. #66960 is **only** when using a u-boot release that doesn't know about the Raspberry Pi 3B+, which would use the Raspberry Pi 3B(not plus) device tree.

Briefly said, if upgrading from a 19.03 system, #66960 is relevant, otherwise it probably isn't.
