From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add systemd system sleep hook dir
Date: Fri, 28 Nov 2014 06:45:44 +0000
Message-ID: <5162.c64860396@nixpkgs.nixlore.dev>
In-Reply-To: <5162@nixpkgs.nixlore.dev>
References: <5162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5162#issuecomment-64860396
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another motivator for adding this: Some software, like upower, expect systemd-sleep to work as documented. Without a patch like this NixOS cannot use the systemd-sleep hooks that software relies on.
If this systemd interface is deprecated then I'll drop the patch. Otherwise I think NixOS should support standard systemd features.
