From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yj: init at 4.0.0
Date: Mon, 24 Jun 2019 13:05:10 +0000
Message-ID: <63621.c505001127@nixpkgs.nixlore.dev>
In-Reply-To: <63621@nixpkgs.nixlore.dev>
References: <63621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63621#issuecomment-505001127
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I’d rather not, because it uses fixed output derivations

No problem. I'm slightly inclined to `buildGoModule` because deps.nix it's a bit of a pain to maintain
