From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Properly build GHC 7.x and some packages in the Darwin sandbox
Date: Fri, 13 Feb 2015 20:31:31 +0000
Message-ID: <6268.c74321819@nixpkgs.nixlore.dev>
In-Reply-To: <6268@nixpkgs.nixlore.dev>
References: <6268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6268#issuecomment-74321819
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When a test suite fails and needs to be disabled, please report the issue upstream and add a link pointing to the appropriate ticket to the override, if possible. Also, if a test suite fails only on Darwin, please disable it for Darwin only.
