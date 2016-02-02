From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] closure-size: nix-serve: include bzip2 on PATH
Date: Tue, 02 Feb 2016 16:56:56 +0000
Message-ID: <12771.c178685533@nixpkgs.nixlore.dev>
In-Reply-To: <12771@nixpkgs.nixlore.dev>
References: <12771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12771#issuecomment-178685533
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, arguably it's cleaner to fix it in the wrapper script than in the systemd service, since the latter makes it work for all users.
