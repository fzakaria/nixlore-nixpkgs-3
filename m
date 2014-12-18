From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] if users.mutableUsers is false, require root password to be set
Date: Thu, 18 Dec 2014 11:20:03 +0000
Message-ID: <5329.c67472963@nixpkgs.nixlore.dev>
In-Reply-To: <5329@nixpkgs.nixlore.dev>
References: <5329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5329#issuecomment-67472963
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed in 9bc8bcbbdcc7cac98686877f09315bb749627732,  tested with fresh iso using `mutableUsers` as false and true.
