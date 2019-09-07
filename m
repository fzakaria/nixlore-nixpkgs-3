From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/orangefs: init at 2.9.7, add modules and test
Date: Sat, 07 Sep 2019 16:32:46 +0000
Message-ID: <67591.c529123730@nixpkgs.nixlore.dev>
In-Reply-To: <67591@nixpkgs.nixlore.dev>
References: <67591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67591#issuecomment-529123730
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kicking the tires on this, nix reports:

`trace: warning: Option `services.orangefs.client.fileSystems' has no description.`

Can you add a description for this?

EDIT: server.fileSystems too :).
