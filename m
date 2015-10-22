From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Owncloud latest
Date: Thu, 22 Oct 2015 22:19:41 +0000
Message-ID: <10514.c150371922@nixpkgs.nixlore.dev>
In-Reply-To: <10514@nixpkgs.nixlore.dev>
References: <10514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10514#issuecomment-150371922
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aborsu this log should be already inside `/var/lib/owncloud/data` directory according to the `OC_CONFIG_PATH` variable which is set here https://github.com/aborsu/nixpkgs/blob/owncloud-latest/nixos/modules/services/web-servers/apache-httpd/owncloud.nix#L361

probably this replace does not match anymore in the newer version https://github.com/aborsu/nixpkgs/blob/owncloud-latest/pkgs/servers/owncloud/default.nix#L17
