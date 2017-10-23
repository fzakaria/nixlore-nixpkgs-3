From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] `NIX_PATH`-free `nixpkgs`
Date: Mon, 23 Oct 2017 16:07:26 +0000
Message-ID: <30399.c338710300@nixpkgs.nixlore.dev>
In-Reply-To: <30399@nixpkgs.nixlore.dev>
References: <30399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30399#issuecomment-338710300
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra: Oh, for some reason I thought the wiki was shut down in favor of the manual.  I didn't realize that the Wiki was revived.  Then I can move this example to the Wiki instead.  I'll also incorporate the feedback to use the `builtins` to fetch the tarball instead of `fetchFromGitHub` from `nixpkgs`

However, I want to point out that you have to copy and paste the bootstrap script by necessity.  If there were a reproducible way to fetch the bootstrap script from the `nixpkgs` repository then you wouldn't need the script in the first place
