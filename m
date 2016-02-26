From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixes default pager environment
Date: Fri, 26 Feb 2016 01:54:54 +0000
Message-ID: <13470.c189076451@nixpkgs.nixlore.dev>
In-Reply-To: <13470@nixpkgs.nixlore.dev>
References: <13470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13470#issuecomment-189076451
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this will regress e.g. git - it normally sets `LESS=-FRSX` but not anymore since it's already set in the environment.
