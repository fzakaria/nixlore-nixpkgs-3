From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` with Gentoo-like use-flags
Date: Sat, 09 Mar 2019 15:01:41 +0000
Message-ID: <56227.c471187071@nixpkgs.nixlore.dev>
In-Reply-To: <56227@nixpkgs.nixlore.dev>
References: <56227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56227#issuecomment-471187071
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not against the now already merged changes itself, but I'd rather have those go through a simple separate PR, then consent can be reached on those changes, and GitHub can also link back to the PR from the commit. Yes PR discussions can sometimes go on for a while, but just committing to master to avoid that is not a good solution imo. In general commits to master directly are discouraged.

Reason I'm bringing this up is because I wanted to review this PR anew, but was very confused when I found that part of it is in master already.
