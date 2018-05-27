From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: setuptools-scm was unable to detect version
Date: Sun, 27 May 2018 13:44:27 +0000
Message-ID: <41136.c392332099@nixpkgs.nixlore.dev>
In-Reply-To: <41136@nixpkgs.nixlore.dev>
References: <41136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41136#issuecomment-392332099
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the solution included both, `leaveDotGit = true` and adding `git` to `natriveBuildInputs`?
