From: "lightbulbjim" <lightbulbjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgdata: add gnome-online-accounts to propagatedBuildInputs
Date: Sat, 27 Jul 2019 03:35:15 +0000
Message-ID: <65442.c515648254@nixpkgs.nixlore.dev>
In-Reply-To: <65442@nixpkgs.nixlore.dev>
References: <65442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65442#issuecomment-515648254
X-GitHub-Login: lightbulbjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should add `gnome-online-accounts` to `propagatedBuildInputs` in `libgdata`.

Oh yeah, that's a better approach. I'll start testing that; note that it might take me a while to complete test builds of all the reverse dependencies.
