From: "sh01" <sh01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: Fix zlib.net URL.
Date: Sun, 08 Jan 2017 15:38:18 +0000
Message-ID: <21753.c271158388@nixpkgs.nixlore.dev>
In-Reply-To: <21753@nixpkgs.nixlore.dev>
References: <21753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21753#issuecomment-271158388
X-GitHub-Login: sh01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That would definitely be nice. Still, this is a simple change right now, and IMO a major improvement in keeping this buildable as part of bootstrap; having it broken is causing me major pain (of the "patch local copy of nixpkgs to work around" kind).
It'll also keep working at least until the zlib version in nixpkgs is changed again.
