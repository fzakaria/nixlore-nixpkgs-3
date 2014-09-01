From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] full nixos inside docker
Date: Mon, 01 Sep 2014 21:23:24 +0000
Message-ID: <3779.c54092457@nixpkgs.nixlore.dev>
In-Reply-To: <3779@nixpkgs.nixlore.dev>
References: <3779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3779#issuecomment-54092457
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

enable = mkDefault config.boot.isContainer maybe
