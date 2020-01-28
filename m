From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustCrate can cause huge closures
Date: Tue, 28 Jan 2020 12:49:57 +0000
Message-ID: <53026.c579230122@nixpkgs.nixlore.dev>
In-Reply-To: <53026@nixpkgs.nixlore.dev>
References: <53026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53026#issuecomment-579230122
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lopsided98 can you test this again on a current nixpkgs master? I think the out/lib split I added some time ago might solve this issue.
