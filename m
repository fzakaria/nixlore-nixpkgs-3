From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot use nix-env from regular user
Date: Fri, 29 Jan 2016 13:32:54 +0000
Message-ID: <12399.c176756474@nixpkgs.nixlore.dev>
In-Reply-To: <12399@nixpkgs.nixlore.dev>
References: <12399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12399#issuecomment-176756474
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am sorry, but I don't feel like I'm making progress understanding your POV. The question I asked can be answered with _yes_ or _no_, but I feel like I'm getting neither.

Anyway, my expectation is that "su username" changes the uid to that user but leaves my current shell environment untouched. If I want the shell environment to change, then I run "su - username". This approach has worked just fine for me for 20+ years of working on Unix, and NixOS is no exception there. If you'd like different semantics implemented, then maybe it's best to propose a concrete change by means of a PR.
