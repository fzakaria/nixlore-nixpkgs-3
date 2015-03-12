From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add expression for Brother DS Series scanner driver
Date: Thu, 12 Mar 2015 16:50:13 +0000
Message-ID: <6766.c78524254@nixpkgs.nixlore.dev>
In-Reply-To: <6766@nixpkgs.nixlore.dev>
References: <6766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6766#issuecomment-78524254
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bstrik That only works if you're using NixOS and install SANE into the system environment via `configuration.nix`, right?  It's not a general solution for non-NixOS users or NixOS users who want to install SANE into their user environment, at least the way I understand things.
