From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsl: 1.16 -> 2.1
Date: Sun, 22 Nov 2015 15:13:36 +0000
Message-ID: <11113.c158765785@nixpkgs.nixlore.dev>
In-Reply-To: <11113@nixpkgs.nixlore.dev>
References: <11113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11113#issuecomment-158765785
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll look into that ASAP.

What would be the preferred option between:

1) `pkgs.gsl` follow upstream and `pkgs.gsl1` maintains backward compatibility
2) keep `pkgs.gsl` as is and introduce `pkgs.gsl2` for newer releases

?
