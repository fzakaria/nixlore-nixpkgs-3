From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] network-manager: declarative config
Date: Sat, 02 Feb 2019 08:44:37 +0000
Message-ID: <12219.c459947682@nixpkgs.nixlore.dev>
In-Reply-To: <12219@nixpkgs.nixlore.dev>
References: <12219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12219#issuecomment-459947682
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm working on a NixOS module for declarative low-level NetworkManager configuration, i.e. through `networking.networkmanager` instead of `networking.wireless`, but allowing to configure all kinds of network connections, i.e. no limit to wireless connections. Once I'm done with that, we could use that as backend for this patch.
