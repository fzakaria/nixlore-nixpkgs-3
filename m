From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add plotinus and module
Date: Tue, 13 Feb 2018 12:31:20 +0000
Message-ID: <34919.c365253231@nixpkgs.nixlore.dev>
In-Reply-To: <34919@nixpkgs.nixlore.dev>
References: <34919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34919#issuecomment-365253231
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another option is setting `environment.variables.GTK3_MODULES`, see for example

https://github.com/NixOS/nixpkgs/blob/b1ba405c3c4555f18fd22c2de0cc1ccdb4d19073/nixos/modules/programs/dconf.nix#L31-L40
