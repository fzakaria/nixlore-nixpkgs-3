From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/networking/wg-quick Add wg-quick options support
Date: Wed, 01 May 2019 18:05:39 +0000
Message-ID: <53043.c488361908@nixpkgs.nixlore.dev>
In-Reply-To: <53043@nixpkgs.nixlore.dev>
References: <53043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53043#issuecomment-488361908
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not automatically, the policy is that opening ports _should_ always be an explicit user configuration (SSH being the only exception to avoid locking oneself out of a remote machine).

The module description _could_ indicate that additional firewall config is needed.
BTW I have not tested wg but I'm not sure I see why wg marks are not considered valid marks. Does setting `checkReversePath` to loose change anything?
