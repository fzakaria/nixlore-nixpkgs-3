From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Upstream sessions
Date: Sun, 07 Oct 2018 16:48:47 +0000
Message-ID: <43992.c427667914@nixpkgs.nixlore.dev>
In-Reply-To: <43992@nixpkgs.nixlore.dev>
References: <43992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43992#issuecomment-427667914
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace @jtojnar We could check that the default session exists when actually building the `desktops` derivation perhaps?
https://github.com/NixOS/nixpkgs/blob/d9d92218ec53129a18740f385a3873973c95ec0d/nixos/modules/services/x11/display-managers/default.nix#L175
