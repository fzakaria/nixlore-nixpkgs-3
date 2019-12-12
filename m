From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Configuration file formats for JSON, INI, YAML and TOML
Date: Thu, 12 Dec 2019 23:44:22 +0000
Message-ID: <75584.c565237371@nixpkgs.nixlore.dev>
In-Reply-To: <75584@nixpkgs.nixlore.dev>
References: <75584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75584#issuecomment-565237371
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Potentially/Eventually these formats might be implemented using `lazyAttrsOf` (or what becomes of it) from https://github.com/NixOS/nixpkgs/pull/70138, such that self-dependent assignments of them will be possible. Edit: This is now done in this PR :)
