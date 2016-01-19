From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssh VerifyHostKeyDNS=yes can not verify sshfp-rr via dnssec
Date: Tue, 19 Jan 2016 17:44:16 +0000
Message-ID: <12470.c172930286@nixpkgs.nixlore.dev>
In-Reply-To: <12470@nixpkgs.nixlore.dev>
References: <12470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12470#issuecomment-172930286
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The option `networking.extraResolvconfConf` from `configuration.nix` allows you to set extra things to pass to the `resolvconf` program that generates that file. Maybe that helps?
