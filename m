From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-generate-config: enable tp_smapi for old ThinkPads
Date: Mon, 25 Dec 2017 14:47:26 +0000
Message-ID: <33026.c353873799@nixpkgs.nixlore.dev>
In-Reply-To: <33026@nixpkgs.nixlore.dev>
References: <33026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33026#issuecomment-353873799
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's rather easy, and the proper place to do it is in `nixos-generate-config`. We already do that in `nixos-hardware`, and it's less than ideal.
