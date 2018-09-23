From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.conduit-extra broken on master
Date: Sun, 23 Sep 2018 13:47:09 +0000
Message-ID: <47218.c423817761@nixpkgs.nixlore.dev>
In-Reply-To: <47218@nixpkgs.nixlore.dev>
References: <47218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47218#issuecomment-423817761
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is bizarre. The test literally runs `cat ChangeLog.md` and the failure looks as though cat received SIGTERM while running.
