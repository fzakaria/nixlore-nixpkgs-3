From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemd units associated with packages don't get picked up
Date: Sun, 24 Jun 2018 11:29:47 +0000
Message-ID: <42434.c399749582@nixpkgs.nixlore.dev>
In-Reply-To: <42434@nixpkgs.nixlore.dev>
References: <42434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42434#issuecomment-399749582
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, that seems awkward, and only works for things integrated via the module system. I don't see an obvious a priori reason why we shouldn't just pick up user units for packages installed via nix-env too...
