From: "linquize" <linquize@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Cabal builder: enable SSE2 on i686
Date: Wed, 02 Apr 2014 23:54:05 +0000
Message-ID: <2111.c39398399@nixpkgs.nixlore.dev>
In-Reply-To: <2111@nixpkgs.nixlore.dev>
References: <2111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2111#issuecomment-39398399
X-GitHub-Login: linquize
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On some CPUs (not old at all) for industrial use, it has no MMX or SSE, though they run @1GHz.
