From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos containers with more security constraints
Date: Fri, 11 Sep 2015 18:26:21 +0000
Message-ID: <9804.c139619923@nixpkgs.nixlore.dev>
In-Reply-To: <9804@nixpkgs.nixlore.dev>
References: <9804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9804#issuecomment-139619923
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also instead of systemd-nspawn we could use https://github.com/opencontainers/runc which is what docker uses and has much better support for linux containers.
