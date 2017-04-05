From: "equalunique" <equalunique@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When /boot is full, system rebuilds fail
Date: Wed, 05 Apr 2017 22:48:14 +0000
Message-ID: <23926.c292019286@nixpkgs.nixlore.dev>
In-Reply-To: <23926@nixpkgs.nixlore.dev>
References: <23926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23926#issuecomment-292019286
X-GitHub-Login: equalunique
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The OP workaround doesn't solve the issue for someone with a gummiboot UEFI install. Running `nixos-rebuild boot` fails because the command simply fills up `/boot` all over again. :(
