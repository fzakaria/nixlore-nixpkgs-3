From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx, postgresql: give corresponding groups permission to read
Date: Mon, 22 Jul 2019 00:17:30 +0000
Message-ID: <46670.c513600165@nixpkgs.nixlore.dev>
In-Reply-To: <46670@nixpkgs.nixlore.dev>
References: <46670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46670#issuecomment-513600165
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing this, as `nginx` 0750 is now possible to implement with `services.nginx.preStart` and PG 0750 moved to https://github.com/NixOS/nixpkgs/pull/65245
