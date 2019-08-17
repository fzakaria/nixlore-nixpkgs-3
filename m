From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/systemd: install sysctl snippets
Date: Sat, 17 Aug 2019 19:30:27 +0000
Message-ID: <66482.c522264418@nixpkgs.nixlore.dev>
In-Reply-To: <66482@nixpkgs.nixlore.dev>
References: <66482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66482#issuecomment-522264418
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 Yes, if you set the sysctl parameter as described in the changelog, systemd-coredump won't be handling coredumps at all, and the kernel will dump the coredump file by itself.
