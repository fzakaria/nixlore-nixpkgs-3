From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ensure glibc uses bash for system()
Date: Sat, 29 Dec 2012 23:27:46 +0000
Message-ID: <236.c11759023@nixpkgs.nixlore.dev>
In-Reply-To: <236@nixpkgs.nixlore.dev>
References: <236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236#issuecomment-11759023
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eelco today implemented https://github.com/NixOS/nix/issues/24 , so with this, chroot builds can be made to include /bin/sh pointing to bash for builds, without touching the system /bin.
