From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipses.plugins: add custom builder
Date: Tue, 29 Sep 2015 19:38:33 +0000
Message-ID: <10125.c144166544@nixpkgs.nixlore.dev>
In-Reply-To: <10125@nixpkgs.nixlore.dev>
References: <10125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10125#issuecomment-144166544
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok :-)

But still the end result is about twice as many lines as before (ref. https://github.com/rycee/nixpkgs/commit/40eae632ea3377a9eeb959481ad867c840520aae). I'm not convinced :-)

But more importantly, you say in the commit message:

"These functions [...] makes `buildEclipsePlugin` correctly install
plugin JAR that require unpacking."

Is that the reason for the increase (bug fix)? Since I'm clearly not seeing what you're seeing, can you try fixing the bug first (in commit 1) and then reduce duplication (in commit 2)?
