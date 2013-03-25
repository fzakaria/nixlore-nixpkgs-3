From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] dbus modularization
Date: Mon, 25 Mar 2013 13:52:13 +0000
Message-ID: <404.c15394051@nixpkgs.nixlore.dev>
In-Reply-To: <404@nixpkgs.nixlore.dev>
References: <404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404#issuecomment-15394051
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How big is the impact of the dbus split? Is it safe to apply to master? Otherwise, x-updates seems more appropriate than stdenv-updates. If we don't want to apply this to master at this time, I'd like to apply just the systemd update.
