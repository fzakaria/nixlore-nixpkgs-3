From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] default applications for xserver specified by mime types
Date: Sat, 31 Jan 2015 21:23:55 +0000
Message-ID: <5966.c72337383@nixpkgs.nixlore.dev>
In-Reply-To: <5966@nixpkgs.nixlore.dev>
References: <5966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5966#issuecomment-72337383
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request is ready to try out in different desktop environments
and just to recap: it works with the `services.xserver.defaultApps` option which adds a package to `systemPackages` with appropriate desktop, `mimeapps.list` and `defaults.list` files, example is in the code and on the top of this pull request. You might need to re-login or restart your desktop manager service.
