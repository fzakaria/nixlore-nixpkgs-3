From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oauth2_proxy: Encode HTML entities in documentation.
Date: Thu, 09 Jun 2016 23:19:49 +0000
Message-ID: <16105.c225055047@nixpkgs.nixlore.dev>
In-Reply-To: <16105@nixpkgs.nixlore.dev>
References: <16105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16105#issuecomment-225055047
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This conflicts with https://github.com/NixOS/nixpkgs/commit/c1cb5ca57e4b067afaa13fd93ed1392ec84c9da2; if you manage to get this to actually fix the build (with this PR, the manual still fails to build), we can revert my patch and use this instead.
