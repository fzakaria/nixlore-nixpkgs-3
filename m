From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/onedrive: init
Date: Thu, 16 Jan 2020 11:14:57 +0000
Message-ID: <77734.c575104815@nixpkgs.nixlore.dev>
In-Reply-To: <77734@nixpkgs.nixlore.dev>
References: <77734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77734#issuecomment-575104815
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SRGOM I'm pretty sure @doronbehar meant you should use `systemd.packages` instead of writing (or copy+pasting) `systemd` unit files. Do a quick grep through nixpkgs and you'll see when upstream has a `systemd` unit file we prefer that.

Also please keep to a consistent 2 spaces per level of indentation.
