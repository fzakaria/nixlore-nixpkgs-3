From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/acme: allowKeysForGroup has no effect after cert is already created
Date: Tue, 04 May 2021 19:08:17 +0000
Message-ID: <48845.c832176526@nixpkgs.nixlore.dev>
In-Reply-To: <48845@nixpkgs.nixlore.dev>
References: <48845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48845#issuecomment-832176526
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This option is now gone in favour of always making the certificates group readable and owned by the acme user, and letting users change only the group that will be applied to them. Closing this issue.
