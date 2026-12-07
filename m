From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: reduce closure sizes by not installing tests
Date: Mon, 07 Dec 2026 15:06:46 +0000
Message-ID: <12379.c7486262913@nixpkgs.nixlore.dev>
In-Reply-To: <12379@nixpkgs.nixlore.dev>
References: <12379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12379#issuecomment-7486262913
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pythonRemoveTestsDirHook` (added in 3973a3c79c25) is enabled by default in `buildPythonPackage` and removes top-level `tests`/`test` directories from the output; it can be disabled with `dontUsePythonRemoveTestsDir`.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
