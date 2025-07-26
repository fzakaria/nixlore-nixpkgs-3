From: "cornservant" <cornservant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services/system/dbus: switching the implementation from "broker" to "dbus" causes `nixos-rebuild switch` to stall
Date: Sat, 26 Jul 2025 18:13:32 +0000
Message-ID: <428577.c3122194452@nixpkgs.nixlore.dev>
In-Reply-To: <428577@nixpkgs.nixlore.dev>
References: <428577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428577#issuecomment-3122194452
X-GitHub-Login: cornservant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yea that's the lesson I learned today, though neither the man pages for `nixos-rebuild` nor the manual entry on [changing the configuration](https://nixos.org/manual/nixos/stable/#sec-changing-config) warned me.

I certainly did not think from the outset that disabling a `programs.*` module (specifically the `programs.uwsm` module) counts as any kind of substantial change.

Closing this issue as duplicate.
