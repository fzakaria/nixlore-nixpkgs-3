From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mighttpd2: add service
Date: Tue, 16 Jan 2018 20:11:47 +0000
Message-ID: <33911.c358089602@nixpkgs.nixlore.dev>
In-Reply-To: <33911@nixpkgs.nixlore.dev>
References: <33911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33911#issuecomment-358089602
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You probably also want to add the module to `nixos/modules/module-list.nix` so that it becomes available without an explicit module import. :)
