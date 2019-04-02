From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meson overrides compiler, ignoring stdenv
Date: Tue, 02 Apr 2019 19:31:21 +0000
Message-ID: <58831.c479161876@nixpkgs.nixlore.dev>
In-Reply-To: <58831@nixpkgs.nixlore.dev>
References: <58831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58831#issuecomment-479161876
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't we drop it now? CC and CXX should be set by stdenv right? I also have a commit to work on cross meson: https://github.com/matthewbauer/nixpkgs/commit/ea4ec78855e41ceceb7612f8af803eb7d1a6aeda but have not had to time to open a pr for it.
