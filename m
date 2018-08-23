From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ninja: 1.8.2 -> 2018-04-10
Date: Thu, 23 Aug 2018 20:54:51 +0000
Message-ID: <45276.c415567885@nixpkgs.nixlore.dev>
In-Reply-To: <45276@nixpkgs.nixlore.dev>
References: <45276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45276#issuecomment-415567885
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I think we would prefer to just bump ninja. Alternatively, you could just add the patch from https://github.com/ninja-build/ninja/pull/1219.patch with a note about it being in the next released version. This would avoid the potential of including other commits that break things.
