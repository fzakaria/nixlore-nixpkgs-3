From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell with `jre` pulls `jdk`
Date: Thu, 26 Jan 2017 13:29:06 +0000
Message-ID: <22140.c275388040@nixpkgs.nixlore.dev>
In-Reply-To: <22140@nixpkgs.nixlore.dev>
References: <22140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22140#issuecomment-275388040
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The shell perhaps doesn't behave ideally for this.  Note that `jre.out == jdk`.
