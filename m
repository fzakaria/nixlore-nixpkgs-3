From: "sballert" <sballert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 404 error with `fetchFromGitLab`
Date: Fri, 12 Oct 2018 09:26:10 +0000
Message-ID: <48215.c429263837@nixpkgs.nixlore.dev>
In-Reply-To: <48215@nixpkgs.nixlore.dev>
References: <48215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48215#issuecomment-429263837
X-GitHub-Login: sballert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also think this is a GitLab issue. This error doesn't appear for all repositories.

`curl --output archive.tar.gz https://gitlab.com/api/v4/projects/gitlab-org%2Fgitlab-ce/repository/archive.tar.gz` 

This works.

`curl --output archive.tar.gz https://gitlab.com/api/v4/projects/bennya%2Fshrink-path.el/repository/archive.tar.gz`

This produces the 404 error. But both repositories are public.

I opened a new Issue in the GitLab Support Tracker (https://gitlab.com/gitlab-com/support-forum/issues/4015).
