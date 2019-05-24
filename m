From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gitea: make use of declarative features where applicable
Date: Fri, 24 May 2019 00:48:07 +0000
Message-ID: <61923.c495433500@nixpkgs.nixlore.dev>
In-Reply-To: <61923@nixpkgs.nixlore.dev>
References: <61923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61923#issuecomment-495433500
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated code to add more declarative goodness via `systemd.tmpfiles.rules` (symlink).
