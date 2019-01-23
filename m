From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx service: reload instead of restart
Date: Wed, 23 Jan 2019 20:35:49 +0000
Message-ID: <24476.c456956252@nixpkgs.nixlore.dev>
In-Reply-To: <24476@nixpkgs.nixlore.dev>
References: <24476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24476#issuecomment-456956252
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh actually, one problem with this is that it breaks the workflow of some people for starting ad-hoc nginx instances, e.g. in a nix-shell, via `systemd.services.nginx.runner`
