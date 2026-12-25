From: "fulsomenko" <fulsomenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanban: 0.9.0 -> 0.14.0
Date: Fri, 25 Dec 2026 20:28:24 +0000
Message-ID: <604843.c8075719245@nixpkgs.nixlore.dev>
In-Reply-To: <604843@nixpkgs.nixlore.dev>
References: <604843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604843#issuecomment-8075719245
X-GitHub-Login: fulsomenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Superseded by #607366.

The `cargoHash` bump here collides with the `__darwinAllowLocalNetworking` line that #607238 added directly beneath it on master, and this `auto-update/kanban` branch lives on r-ryantm's fork, so it can't be rebased to resolve the conflict. #607366 re-submits the same 0.9.0 -> 0.14.0 update on top of current master (which already carries the darwin fix), so it merges cleanly.

Marking this as superseded — could a maintainer close it? I don't have write access to close it myself.
