From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services/system/dbus: switching the implementation from "broker" to "dbus" causes `nixos-rebuild switch` to stall
Date: Sat, 26 Jul 2025 14:49:59 +0000
Message-ID: <428577.c3122013746@nixpkgs.nixlore.dev>
In-Reply-To: <428577@nixpkgs.nixlore.dev>
References: <428577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428577#issuecomment-3122013746
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's why you don't use `switch` when making substantial changes, you use `boot` and reboot.

also, basically a duplicate of #308925
