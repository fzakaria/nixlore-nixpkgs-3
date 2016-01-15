From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add iozone to repository, add self to maintainers.
Date: Fri, 15 Jan 2016 14:07:45 +0000
Message-ID: <12387.c171969706@nixpkgs.nixlore.dev>
In-Reply-To: <12387@nixpkgs.nixlore.dev>
References: <12387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12387#issuecomment-171969706
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, correct. On some occasions we also symlink together many output paths to create an environment with packages "installed in it", e.g. for `~/.nix-profile` or `/run/current-system/sw`.
