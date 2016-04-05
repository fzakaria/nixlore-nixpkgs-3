From: "angus-g" <angus-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add Caddy and its NixOS module
Date: Tue, 05 Apr 2016 03:55:54 +0000
Message-ID: <11987.c205630973@nixpkgs.nixlore.dev>
In-Reply-To: <11987@nixpkgs.nixlore.dev>
References: <11987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11987#issuecomment-205630973
X-GitHub-Login: angus-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the version bump for `dns` might break some other packages (like `skydns` in the CI). Not sure what the best course of action is here.
