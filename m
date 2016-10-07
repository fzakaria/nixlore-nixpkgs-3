From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: deprecation, warnRenamed, release constants
Date: Fri, 07 Oct 2016 06:46:05 +0000
Message-ID: <19315.c252165633@nixpkgs.nixlore.dev>
In-Reply-To: <19315@nixpkgs.nixlore.dev>
References: <19315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19315#issuecomment-252165633
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(bikeshedding) I'd prefer changing `renamedWarning` to `warnRenamed`.

Additionally using `lib.warn` adds a "WARNING: " prefix if you use it instead of `builtins.trace`.
