From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: remove dependencies on local-fs.target
Date: Mon, 16 Sep 2019 15:56:45 +0000
Message-ID: <67858.c531840967@nixpkgs.nixlore.dev>
In-Reply-To: <67858@nixpkgs.nixlore.dev>
References: <67858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67858#issuecomment-531840967
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sysinit.target gets added to both After= and Requires=:

> sysinit.target
> 
> systemd automatically adds dependencies of the types Requires= and After= for this target unit to all services (except for those with DefaultDependencies=no).
