From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use systemd-sysusers
Date: Sun, 06 Mar 2016 16:41:03 +0000
Message-ID: <3191.c192928236@nixpkgs.nixlore.dev>
In-Reply-To: <3191@nixpkgs.nixlore.dev>
References: <3191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3191#issuecomment-192928236
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The scripts are not what I would call "mature"; [they](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/update-users-groups.pl) are littered with "FIXME". That being said, systemd-sysusers cannot make ordinary users, so the perl script seems preferable at the moment.
