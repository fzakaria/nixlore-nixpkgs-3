From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing man pages for packages with multiple outputs
Date: Wed, 04 Apr 2018 19:16:02 +0000
Message-ID: <24717.c378714102@nixpkgs.nixlore.dev>
In-Reply-To: <24717@nixpkgs.nixlore.dev>
References: <24717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24717#issuecomment-378714102
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually correction on that- there is already a builtin buildenv. But it is much simpler than buildenv.pl:

https://github.com/NixOS/nix/blob/03d8136b02e8c5929dfc9db91214e34bdc8089be/corepkgs/buildenv.nix
