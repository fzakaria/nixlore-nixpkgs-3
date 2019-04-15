From: "Thesola10" <Thesola10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crumbs: init at version 0.0.3
Date: Mon, 15 Apr 2019 11:25:07 +0000
Message-ID: <58960.c483213200@nixpkgs.nixlore.dev>
In-Reply-To: <58960@nixpkgs.nixlore.dev>
References: <58960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58960#issuecomment-483213200
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The original repo mentions a `/etc/crumbs.conf` file, and a quick `strace` confirms that our built `crumbs` accesses it from its derivation path (expected). Should I add configuration entries to generate the file? And if so, would the config entry go in `nixos/modules/programs/`?
