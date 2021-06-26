From: "RocketPuppy" <RocketPuppy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vsftpd: mistake in module help text. 'sslEnable' doesn't exist
Date: Sat, 26 Jun 2021 19:40:51 +0000
Message-ID: <84188.c869052276@nixpkgs.nixlore.dev>
In-Reply-To: <84188@nixpkgs.nixlore.dev>
References: <84188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84188#issuecomment-869052276
X-GitHub-Login: RocketPuppy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not to make this unstale, but to anyone looking for this `ssl_enable` is set automatically by specifying `rsaCertFile`. See https://github.com/NixOS/nixpkgs/blob/nixos-21.05/nixos/modules/services/networking/vsftpd.nix#L109
