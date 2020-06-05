From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add zfs-import.target for all zfs mounts in fileSystems
Date: Fri, 05 Jun 2020 08:52:10 +0000
Message-ID: <31350.c639349544@nixpkgs.nixlore.dev>
In-Reply-To: <31350@nixpkgs.nixlore.dev>
References: <31350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31350#issuecomment-639349544
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is better to use zfs's systemd mount generator: https://github.com/NixOS/nixpkgs/issues/89396
