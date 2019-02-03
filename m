From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ugtrain: init at 0.4.1
Date: Sun, 03 Feb 2019 22:08:57 +0000
Message-ID: <53407.c460093456@nixpkgs.nixlore.dev>
In-Reply-To: <53407@nixpkgs.nixlore.dev>
References: <53407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53407#issuecomment-460093456
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What? You understand that if I don't include stdenv_32bit and the multilib flag, the 32bit libraries for this package won't build on `system = "x86_64-linux"`, right? These libs are meant to facilitate debugging of 32bit binaries on a 64bit system. You'll have to explain in more detail what you intend for me to change.
