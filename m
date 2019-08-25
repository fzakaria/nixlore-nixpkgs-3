From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/transmission: make user configurable
Date: Sun, 25 Aug 2019 11:32:42 +0000
Message-ID: <67393.c524622767@nixpkgs.nixlore.dev>
In-Reply-To: <67393@nixpkgs.nixlore.dev>
References: <67393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67393#issuecomment-524622767
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@c0deaddict a system user account, or a regular user account for a person? I'm trying to head off people running systemd **system** level services as regular user accounts because services running as regular user accounts should usually be run as systemd **user** level services. We've run into some problems when people configure `user` options as their own account and I believe we'll run into more. There is no policy or preferred way to code something like this yet, so I can't point you in the right direction... I'm just trying to keep an eye out for more problems.
