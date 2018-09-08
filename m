From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qesteidutil: Fixes build from Qt upgrade.
Date: Sat, 08 Sep 2018 06:06:56 +0000
Message-ID: <46083.c419616419@nixpkgs.nixlore.dev>
In-Reply-To: <46083@nixpkgs.nixlore.dev>
References: <46083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46083#issuecomment-419616419
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of patching, we could use the latest git revision, name the nixpkgs version `unstable-2018-xx-xx` and add something like "unsupported development version, use installer... for the official version" to the description.
