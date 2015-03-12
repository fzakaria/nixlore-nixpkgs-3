From: "bstrik" <bstrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add expression for Brother DS Series scanner driver
Date: Thu, 12 Mar 2015 16:42:17 +0000
Message-ID: <6766.c78521649@nixpkgs.nixlore.dev>
In-Reply-To: <6766@nixpkgs.nixlore.dev>
References: <6766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6766#issuecomment-78521649
X-GitHub-Login: bstrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can make your scannerdriver known to sane by using:

hardware.sane.extraBackends = [ pkgs.pkgnamehere ];
