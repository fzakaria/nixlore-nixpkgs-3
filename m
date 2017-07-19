From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling TLS via `users.ldap` disables peer checking
Date: Wed, 19 Jul 2017 20:01:35 +0000
Message-ID: <27506.c316499983@nixpkgs.nixlore.dev>
In-Reply-To: <27506@nixpkgs.nixlore.dev>
References: <27506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27506#issuecomment-316499983
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has to be fixed for stable. We might break setups, but that's acceptable in this case IMHO. We have to send an advisory to nix-devel and nix-security to inform our users though.

@grahamc Do you intend to fix this? I can handle this or support you.
