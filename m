From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nss lookups on many non-NixOS distros broken after glibc upgrade (whoami: "cannot find name for user ID", openssh (ssh): "no user exists for uid", emacs: "user has no home directory")
Date: Fri, 17 Nov 2017 06:41:19 +0000
Message-ID: <31700.c345158877@nixpkgs.nixlore.dev>
In-Reply-To: <31700@nixpkgs.nixlore.dev>
References: <31700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31700#issuecomment-345158877
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

035b5892457d7d198090dc6a68cac2b99d2fec52 should fix this when it reaches master. See https://bugs.archlinux.org/task/54592.
