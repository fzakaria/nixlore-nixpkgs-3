From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networking: Add the FQDN and hostname to /etc/hosts
Date: Fri, 22 May 2020 19:21:02 +0000
Message-ID: <76542.c632869147@nixpkgs.nixlore.dev>
In-Reply-To: <76542@nixpkgs.nixlore.dev>
References: <76542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76542#issuecomment-632869147
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

currently staging fails to build due to https://github.com/NixOS/nixpkgs/pull/86954#issuecomment-629780551. I poked in that issue.

Anyways, as this is mostly a module update, and not a world rebuild, it can probably target `master` just fine.
