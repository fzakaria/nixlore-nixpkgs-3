From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Default RestartSec for xserver
Date: Fri, 01 Aug 2014 11:43:01 +0000
Message-ID: <3426.c50875282@nixpkgs.nixlore.dev>
In-Reply-To: <3426@nixpkgs.nixlore.dev>
References: <3426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3426#issuecomment-50875282
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should be able to set `systemd.services.display-manager.serviceConfig.RestartSec`.
