From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recent changes in gettext break git (at least git-rebase)
Date: Sat, 20 Feb 2016 13:50:40 +0000
Message-ID: <13150.c186602923@nixpkgs.nixlore.dev>
In-Reply-To: <13150@nixpkgs.nixlore.dev>
References: <13150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13150#issuecomment-186602923
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce the issue with master. 
The original culprit is from me: https://github.com/zimbatm/nixpkgs/commit/c38eb526d59e2fcc985a0459e94a6ad30b1d3706
I am starting to think that we should maybe revert that change until the whole chain is fixed.
