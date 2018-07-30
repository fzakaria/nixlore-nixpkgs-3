From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] consul: 0.9.3 -> 1.2.2
Date: Mon, 30 Jul 2018 13:45:39 +0000
Message-ID: <44192.c408868643@nixpkgs.nixlore.dev>
In-Reply-To: <44192@nixpkgs.nixlore.dev>
References: <44192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44192#issuecomment-408868643
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. Please revert the `buildGoPackage` thing. Otherwise upgrading go becomes harder.
