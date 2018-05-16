From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell generic-builder: add doHpack (defaults to false)
Date: Wed, 16 May 2018 23:37:15 +0000
Message-ID: <40557.c389698759@nixpkgs.nixlore.dev>
In-Reply-To: <40557@nixpkgs.nixlore.dev>
References: <40557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40557#issuecomment-389698759
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand @peti’s concern and to be fair, adding a line to `preConfigure` and creating a helper in `lib` sounds like a sensible idea.
