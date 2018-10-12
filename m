From: "sballert" <sballert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 404 error with `fetchFromGitLab`
Date: Fri, 12 Oct 2018 09:48:39 +0000
Message-ID: <48215.c429270217@nixpkgs.nixlore.dev>
In-Reply-To: <48215@nixpkgs.nixlore.dev>
References: <48215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48215#issuecomment-429270217
X-GitHub-Login: sballert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Problem is the dot in the repository name. There is already an existing issue https://gitlab.com/gitlab-org/gitlab-ce/issues/38537. I think this issue can be closed then.
