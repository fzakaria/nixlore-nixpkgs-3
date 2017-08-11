From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinentry: fix keyboard/pointer grabbing bugs
Date: Fri, 11 Aug 2017 18:52:50 +0000
Message-ID: <27917.c321891767@nixpkgs.nixlore.dev>
In-Reply-To: <27917@nixpkgs.nixlore.dev>
References: <27917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27917#issuecomment-321891767
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`0006-gtk2-Fix-a-problem-with-fvwm.patch` is cherry picked from https://github.com/gpg/pinentry/commit/b0e0bdeac5d40ca645afc9017778b39a26303523.

I read somewhere that patches should only fix NixOS specific problems or security issues. I cannot find the policy now, maybe it is okay.

The master branch has some other gtk2 and tiling managers related commits so the second problem might also be fixed there. If it works, we could upgrade pinentry to https://github.com/gpg/pinentry/commits/1590b664d88be8386a4664c2994b685187d1eb25, there is already a precedent of some packages being pinned to unreleased version.
