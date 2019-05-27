From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xdg/mime: disable fdatasync when building the XDG MIME database
Date: Mon, 27 May 2019 22:32:35 +0000
Message-ID: <62076.c496315404@nixpkgs.nixlore.dev>
In-Reply-To: <62076@nixpkgs.nixlore.dev>
References: <62076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62076#issuecomment-496315404
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Benchmark: For my configuration, adding a new package to `systemPackages` was previously ~30s, whereas with this change it's only ~15s :o
