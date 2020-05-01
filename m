From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "PHP maintainer team"
Date: Fri, 01 May 2020 07:53:12 +0000
Message-ID: <86341.c622289239@nixpkgs.nixlore.dev>
In-Reply-To: <86341@nixpkgs.nixlore.dev>
References: <86341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86341#issuecomment-622289239
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was planning to merge #85026 before #85575 and then had a email asking "why isn't this merged yet" and I thought "yes, I was planning to merge that by now".

So I merged #85575 before #85026 which created huge conflicts in #85026. 

So I reverted #85575, merged #85026, rebased and resolved the conflicts and created/merged #86342 to introduce the maintainer team.
