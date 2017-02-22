From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Python: deterministic interpreters
Date: Wed, 22 Feb 2017 15:05:00 +0000
Message-ID: <22585.c281694803@nixpkgs.nixlore.dev>
In-Reply-To: <22585@nixpkgs.nixlore.dev>
References: <22585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22585#issuecomment-281694803
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Versions 2.7, 3.5 and 3.6 are now reproducible. I've applied the patches to 3.4 as well but there's one file left causing problems. I've updated the docs and the release notes. The issue with `sysconfigdata` I keep for later.

I think this is ready now. What say you?
