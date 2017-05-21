From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manual: add "declarative package management" section
Date: Sun, 21 May 2017 20:36:14 +0000
Message-ID: <25955.c302961441@nixpkgs.nixlore.dev>
In-Reply-To: <25955@nixpkgs.nixlore.dev>
References: <25955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25955#issuecomment-302961441
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for record, I personally prefer using simple attrmaps instead of `buildEnv`; I find that more flexible and better working together with `nix-env`.  Still, in general I do find it useful to document such howto/cookbook/best-practice stuff.
