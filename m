From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: remove only .git folder
Date: Thu, 19 May 2016 18:29:42 +0000
Message-ID: <15469.c220412271@nixpkgs.nixlore.dev>
In-Reply-To: <15469@nixpkgs.nixlore.dev>
References: <15469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15469#issuecomment-220412271
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There might be another change needed to fetchgit (remove the current naming of produce .drv so it matches new builtins.fetchgit).

Should we revert this and do both changes at the same time together with hash updates?
