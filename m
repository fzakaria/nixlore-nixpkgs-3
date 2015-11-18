From: "lfam" <lfam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing 0.11.25 -> 0.12.2
Date: Wed, 18 Nov 2015 23:38:22 +0000
Message-ID: <10952.c157899476@nixpkgs.nixlore.dev>
In-Reply-To: <10952@nixpkgs.nixlore.dev>
References: <10952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10952#issuecomment-157899476
X-GitHub-Login: lfam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should keep both sides of an incompatible  update in the repos
because people run Syncthing on a variety of platforms that are updated
independently, at different times. Each user can only update their
cluster to the new version once all their platforms have support.

On Wed, Nov 18, 2015, at 16:40, devhell wrote:

> Considering that syncthing normally auto-updates, I'd like to see an
> actual example of people needing 0.11. Also, discovery service seems
> to be getting flaky lately.
> 
> — Reply to this email directly or view it on GitHub[1].

Links:
1. https://github.com/NixOS/nixpkgs/pull/10952#issuecomment-157873555
