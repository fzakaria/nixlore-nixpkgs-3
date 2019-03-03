From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Usability: warn about nonexistent phases
Date: Sun, 03 Mar 2019 14:19:54 +0000
Message-ID: <56785.c469027493@nixpkgs.nixlore.dev>
In-Reply-To: <56785@nixpkgs.nixlore.dev>
References: <56785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56785#issuecomment-469027493
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes that's correct, sorry for not being clear.

I mean if I pass `.overrideAttrs` on some derivation that has a `builder = someScript`, and I try to say, override `patchPhase`, without realizing it has a custom builder, I could be left wondering why my patches are missing.
