From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: no package for powerDNS
Date: Sun, 15 Jan 2017 12:52:36 +0000
Message-ID: <18703.c272693318@nixpkgs.nixlore.dev>
In-Reply-To: <18703@nixpkgs.nixlore.dev>
References: <18703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18703#issuecomment-272693318
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aljones15 There is `services.powerdns.enable` and `services.powerdns.extraConfig`. You can get more info on those by invoking `nixos-option` with one of them.

Note that powerdns is current only available on master/unstable and not in 16.09/stable.
