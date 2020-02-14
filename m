From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Configuration file formats for JSON, INI, YAML and TOML
Date: Fri, 14 Feb 2020 21:25:47 +0000
Message-ID: <75584.c586478957@nixpkgs.nixlore.dev>
In-Reply-To: <75584@nixpkgs.nixlore.dev>
References: <75584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75584#issuecomment-586478957
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nah, I'm in the process of writing decent tests for this. Also needs some docs still..

Nice idea though! With the generation potentially happening at build time now, using `jq` to prettify it will be very easy! I'll do that too
