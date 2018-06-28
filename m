From: "timor" <timor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceres-solver: clean up cmake configuration
Date: Thu, 28 Jun 2018 07:56:14 +0000
Message-ID: <42661.c400946619@nixpkgs.nixlore.dev>
In-Reply-To: <42661@nixpkgs.nixlore.dev>
References: <42661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42661#issuecomment-400946619
X-GitHub-Login: timor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah Ok.  Then it seems I misunderstood how `propagatedBuildInputs` is to be used.  You are right that colmap does not pull in eigen3_3 by itself, only when specifying that explicitly, thus causing the conflict with the available ceres-solver.

As for the cleanup part, I would still like to have that merged.  Should I change this PR or create a new one?
