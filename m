From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] eid-mw: 4.1.9 -> 4.4.1
Date: Wed, 09 May 2018 18:58:37 +0000
Message-ID: <40237.c387841297@nixpkgs.nixlore.dev>
In-Reply-To: <40237@nixpkgs.nixlore.dev>
References: <40237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40237#issuecomment-387841297
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bfortz eval fails because you're not listed in `maintainer-list.nix` on 18.03. Please add a commit to fix that.
