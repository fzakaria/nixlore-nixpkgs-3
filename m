From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [20.03] buildRustCrate fixes backports
Date: Tue, 31 Mar 2020 09:46:58 +0000
Message-ID: <83601.c606517050@nixpkgs.nixlore.dev>
In-Reply-To: <83601@nixpkgs.nixlore.dev>
References: <83601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83601#issuecomment-606517050
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dear @NixOS/nixos-release-managers,

Please consider this for inclusion into 20.03. This carries a bunch of bug fixes and other QoL improvements. Since we have a very low amount of actual `buildRustCrate` users in nixpkgs the impact is very minimal. There are a few rebuilds but no new failures.

It would be great to have this in 20.03 since it also improves the compatibility with Darwin.
