From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing documentation of fetchpatch
Date: Fri, 03 Jun 2022 09:13:23 +0000
Message-ID: <48569.c1145765173@nixpkgs.nixlore.dev>
In-Reply-To: <48569@nixpkgs.nixlore.dev>
References: <48569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48569#issuecomment-1145765173
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the confusing part here is that the arguments for `fetchpatch` are documented in `doc/contributing/coding-conventions.chapter.md`, not `doc/builders/fetchers.chapter.md`. I'll send a PR moving it to the latter location, and a hyperlink to the former.
