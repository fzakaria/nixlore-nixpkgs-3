From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl: warn on rev archives, resolves #32999
Date: Tue, 16 Oct 2018 13:47:01 +0000
Message-ID: <48325.c430243767@nixpkgs.nixlore.dev>
In-Reply-To: <48325@nixpkgs.nixlore.dev>
References: <48325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48325#issuecomment-430243767
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc Has `fetchzip` vs `fetchFromGit{Hub,Lab}` debate seen any resolution so far?

Either way, I've applied your feedback. Now it prints `warning: archives from GitHub revisions should use fetchFromGitHub`, and a corresponding line for GitLab.
