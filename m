From: "amiloradovsky" <amiloradovsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] planner: making Gantt and Resource Usage views usable
Date: Sat, 10 Dec 2016 03:07:58 +0000
Message-ID: <21012.c266174891@nixpkgs.nixlore.dev>
In-Reply-To: <21012@nixpkgs.nixlore.dev>
References: <21012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21012#issuecomment-266174891
X-GitHub-Login: amiloradovsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bug appears to be NixOS-specific: about a year ago I installed Planner on Arch and haven't noticed anything similar, yet the patches there seem unrelated to any such issue.

https://www.archlinux.org/packages/community/x86_64/planner/

Earlier I also noticed similar strange behavior with e.g. `xsetroot -mod` on NixOS, but not on Arch. So it seems to be a low-level drawing, maybe even X11-related, bug specific to NixOS.
Identifying which one exacly would be nice, but until then...
