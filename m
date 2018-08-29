From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Deprecate platform aliases
Date: Wed, 29 Aug 2018 23:09:05 +0000
Message-ID: <45717.c417136294@nixpkgs.nixlore.dev>
In-Reply-To: <45717@nixpkgs.nixlore.dev>
References: <45717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45717#issuecomment-417136294
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> where there are (hopefully!) people watching out that code merged to Nixpkgs has at least some form of internal consistency (or if not, you're going to have consistency problems anyway).

In the past, I have experiences the anti-pattern where on two different contributions, I was told to go from A to B, then on the second, from B to A. (Don't remember if this was code style, or API use.)

Given a mechanism that keeps the code working, but alerts usage of deprecated (removed **later** in the future / not right now) allows code to keep being backwards compatible, and mechanizes the consistency on those APIs.

And this comment is out of scope of the technical side of this PR, and should go into considering the deprecation mechanisms and policies later.

Splitting my comment so I can later hide this one as being irrelevant to the discussion
