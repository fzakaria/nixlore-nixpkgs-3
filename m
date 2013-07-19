From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pari: Updated to 2.5.4, fixed GMP and readline support.
Date: Fri, 19 Jul 2013 15:51:56 +0000
Message-ID: <769.c21258382@nixpkgs.nixlore.dev>
In-Reply-To: <769@nixpkgs.nixlore.dev>
References: <769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/769#issuecomment-21258382
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks good. I only have some style comments.
- It is customary to use 2 spaces per indent level, not 4
- (nitpick) stdenv is usually the first argument, not last (the most common things first I guess)
- (nitpick) meta attributes are usually at the very end of the expression. Now one could argue that it makes more sense to group "name" and "meta" together (I actually like it!), but right now it is a bit "different" than the other expressions.
