From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build kernel-4.7.7
Date: Fri, 21 Oct 2016 02:42:01 +0000
Message-ID: <19698.c255280146@nixpkgs.nixlore.dev>
In-Reply-To: <19698@nixpkgs.nixlore.dev>
References: <19698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19698#issuecomment-255280146
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hrm, I'm stumped, it works here, on current master. I've no idea what could account for this discrepancy ...

Can you try e.g., `nix-build /path/to/development/checkout -A linux_grsec_nixos.configfile`, ensuring there are no overrides and whatnot?
