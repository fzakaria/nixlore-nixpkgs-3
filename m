From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubernetes: add generic builder and kops stable versions
Date: Fri, 13 Sep 2019 19:24:10 +0000
Message-ID: <66496.c531361399@nixpkgs.nixlore.dev>
In-Reply-To: <66496@nixpkgs.nixlore.dev>
References: <66496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66496#issuecomment-531361399
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And I might have answer for that, I was working hard to make improvements to kubernetes nixos module, the current progress can be seen here: https://github.com/xtruder/nixpkgs/tree/nixos/kubernetes/refactoring that should also take into account multiple versions. Unfortunately I did not have time to make proper pull request 😕 I can see what I can do in following weekends, but I want to have tests for all versions of kubernetes that we have in nixpkgs, this would be ideal.
