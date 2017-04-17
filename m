From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `/etc` handling (`overlayfs`, with case study on a non-NixOS Nix-based system)
Date: Mon, 17 Apr 2017 17:34:47 +0000
Message-ID: <24967.c294536624@nixpkgs.nixlore.dev>
In-Reply-To: <24967@nixpkgs.nixlore.dev>
References: <24967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24967#issuecomment-294536624
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's also the interruption concern, if there's a bug in the script or some other sort of failure, the etc preparation script can leave the system in a weird state.
