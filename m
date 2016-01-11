From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quicksynergy: init at 0.9.0
Date: Mon, 11 Jan 2016 21:01:55 +0000
Message-ID: <12325.c170688695@nixpkgs.nixlore.dev>
In-Reply-To: <12325@nixpkgs.nixlore.dev>
References: <12325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12325#issuecomment-170688695
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Passing whole `pkgs` is considered a bad style IIRC.
- Plugging into all-packages.nix is missing.
- I'm suspicious of `license = pkgs.license.GPL2;` (existence of this attribute path).
