From: "eamsden" <eamsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gcc: Move target libraries to `lib` output when building a cross compiler
Date: Thu, 05 Mar 2020 00:05:01 +0000
Message-ID: <81781.c594951762@nixpkgs.nixlore.dev>
In-Reply-To: <81781@nixpkgs.nixlore.dev>
References: <81781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81781#issuecomment-594951762
X-GitHub-Login: eamsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@illegalprime this pulls in stuff from your PR #58606. Do you mind if I take over since the last commit to that PR was April of last year?? I'll make sure you're still credited with authorship in the git commits.

@lopsided98 you had an alternate way of fixing this, right? Does it work for armv7l and across gcc versions too? If so maybe we should compare these approaches and pick one to advocate for merging.
