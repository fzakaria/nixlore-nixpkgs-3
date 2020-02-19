From: "scoates" <scoates@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pipenv won't install on current nixpkgs-unstable
Date: Wed, 19 Feb 2020 20:08:56 +0000
Message-ID: <80087.c588424270@nixpkgs.nixlore.dev>
In-Reply-To: <80087@nixpkgs.nixlore.dev>
References: <80087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80087#issuecomment-588424270
X-GitHub-Login: scoates
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, this appears to fix it: https://github.com/NixOS/nixpkgs/commit/5ca385e1e9f2db0caa93721d147f89c0d9ea0f0d  (but also does not yet seem to be in -unstable)
