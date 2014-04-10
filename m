From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make __DATE__/__TIME__ deterministic when NIX_ENFORCE_PURITY=1
Date: Thu, 10 Apr 2014 00:31:05 +0000
Message-ID: <2187.c40031997@nixpkgs.nixlore.dev>
In-Reply-To: <2187@nixpkgs.nixlore.dev>
References: <2187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2187#issuecomment-40031997
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any way to do this so that gcc spits out a warning? Would be nice if we could see in the logs when these macros are used.
