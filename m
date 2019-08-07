From: "reanimus" <reanimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] roon-server: disable DynamicUser
Date: Wed, 07 Aug 2019 20:34:26 +0000
Message-ID: <66291.c519258531@nixpkgs.nixlore.dev>
In-Reply-To: <66291@nixpkgs.nixlore.dev>
References: <66291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66291#issuecomment-519258531
X-GitHub-Login: reanimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I think it would be useful at make managing permissions easier. Roon itself is usually packaged to run as root, which means it usually ignores a lot of this (and it makes some assumptions about things it can do)
