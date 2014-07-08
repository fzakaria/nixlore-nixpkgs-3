From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Be more obvious about using bash features
Date: Tue, 08 Jul 2014 15:10:42 +0000
Message-ID: <3207.c48350780@nixpkgs.nixlore.dev>
In-Reply-To: <3207@nixpkgs.nixlore.dev>
References: <3207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3207#issuecomment-48350780
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about "/usr/bin/env bash" then? The shebang will also be "fixed" in the fixupPhase, and we have "documented" that the script requires bash instead of a plain POSIX shell.

Also, if using a test that requires "[[" then we should use "[[", IMHO. Although I prefer not to use bashisms (when possible).
