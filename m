From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azul-zulu: New package
Date: Thu, 28 May 2015 16:19:22 +0000
Message-ID: <8041.c106457937@nixpkgs.nixlore.dev>
In-Reply-To: <8041@nixpkgs.nixlore.dev>
References: <8041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8041#issuecomment-106457937
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I'm ultimately curious what "certified build" even means in our world. If you're using nix and don't trust our build stack, you're in for some pain. If they're bundling some special patches to OpenJDK, perhaps we should make a separate expression that includes their patches. If not, I don't see the point.
