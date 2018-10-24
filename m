From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] programs.sway-beta: module init (temporary until sway-beta becomes sway-1.0)
Date: Wed, 24 Oct 2018 21:52:35 +0000
Message-ID: <48916.r168131656@nixpkgs.nixlore.dev>
In-Reply-To: <48916@nixpkgs.nixlore.dev>
References: <48916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48916#pullrequestreview-168131656
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM
@xeji @matthewbauer If you don't have any complaints I'd merge it tomorrow (or feel free to merge it yourself if you want).

> At this point can’t we just ask users to put sway in systemPackages? That seems like an easier thing here.

@matthewbauer Good point, the module was pretty minimal at the time of your comment. But IMO the current version is already helpful and makes it easier to try out Sway and it's also possible that the module will grow until the final release of Sway 1.0 (the documentation isn't completely up-to-date yet).

Reviewed-by: primeos <primeos@users.noreply.github.com>
