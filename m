From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate: enable gvfs service
Date: Thu, 28 Feb 2019 14:33:36 +0000
Message-ID: <56469.c468294201@nixpkgs.nixlore.dev>
In-Reply-To: <56469@nixpkgs.nixlore.dev>
References: <56469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56469#issuecomment-468294201
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a reason we don't set `GIO_MODULES` appropriately based on `gfvs.enable` (why should this be pushed out to anywhere that enables it)? Is the problem that we don't ("yet") have written a mechanism for doing this that combines nicely as needed?
