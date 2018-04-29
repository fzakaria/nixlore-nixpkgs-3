From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Replace netcat-openbsd with libressl
Date: Sun, 29 Apr 2018 23:12:40 +0000
Message-ID: <39634.c385289359@nixpkgs.nixlore.dev>
In-Reply-To: <39634@nixpkgs.nixlore.dev>
References: <39634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39634#issuecomment-385289359
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer: This is mainly a NixOS issue anyway, because `netcat-openbsd` is part of NixOS by default so scripts and services that depend on it might break due to the change. As for the release notes in general... we don't have a real `nixpkgs` release, only NixOS releases which ship a certain snapshot of `nixpkgs` with it.
