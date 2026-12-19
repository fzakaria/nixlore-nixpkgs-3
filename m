From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snapper: use systemd units from upstream
Date: Sat, 19 Dec 2026 17:43:23 +0000
Message-ID: <604300.r6425321015@nixpkgs.nixlore.dev>
In-Reply-To: <604300@nixpkgs.nixlore.dev>
References: <604300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604300#pullrequestreview-6425321015
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I don't think this is valid direction. This makes it impossible to override settings with mkForce, remove service dependencies etc. We should fix the dependencies in the module.
