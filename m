From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Quoting "$vars" in xsession
Date: Sat, 29 Apr 2017 15:20:00 +0000
Message-ID: <25199.c298175246@nixpkgs.nixlore.dev>
In-Reply-To: <25199@nixpkgs.nixlore.dev>
References: <25199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25199#issuecomment-298175246
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Together with #25138 this should fix all problems with all display/login managers. I would wait ~1 week (to see if this will cause any unexpected problems on `nixos-unstable`) and backport both commits to `17.03` (after testing it on that branch).
