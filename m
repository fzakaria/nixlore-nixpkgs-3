From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Bump patchelf and patchelfUnstable to 0.10
Date: Tue, 02 Apr 2019 00:03:30 +0000
Message-ID: <58715.c478791246@nixpkgs.nixlore.dev>
In-Reply-To: <58715@nixpkgs.nixlore.dev>
References: <58715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58715#issuecomment-478791246
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR still didn't make tests on non-musl platforms working, but they were broken before anyway (for Unstable; they were disabled for regular version.)

And I am sorry for the mess with assignees, I incorrectly pushed a master branch to staging that triggered lots of unrelated assignees.
