From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Boot hangs with encrypted home and plasma
Date: Mon, 01 Oct 2018 05:52:20 +0000
Message-ID: <47577.c425796520@nixpkgs.nixlore.dev>
In-Reply-To: <47577@nixpkgs.nixlore.dev>
References: <47577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47577#issuecomment-425796520
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A side-effect of this is that ```nixos-rebuild test|switch``` will also prompt for the password to unlock the volume which is admittedly not critical - just annoying.
