From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termtosvg: init at 0.3.0
Date: Thu, 05 Jul 2018 14:46:29 +0000
Message-ID: <43069.c402747046@nixpkgs.nixlore.dev>
In-Reply-To: <43069@nixpkgs.nixlore.dev>
References: <43069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43069#issuecomment-402747046
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't look like a library and does not belong in `pythonPackages`.
`./pkgs/tools/misc/` is probably the correct location.
