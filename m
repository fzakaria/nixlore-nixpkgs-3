From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] More helpful message when refusing to evaluate "broken" package
Date: Sat, 03 May 2014 19:21:56 +0000
Message-ID: <2455.c42114000@nixpkgs.nixlore.dev>
In-Reply-To: <2455@nixpkgs.nixlore.dev>
References: <2455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2455#issuecomment-42114000
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iElectric: Would you rather have the link than the text? Or are you suggesting it as a compromise? For the latter, I agree, it's better than what we currently have. But I feel having the text right there is much more user friendly (e.g. what if you're offline?).

Like I said in my previous comment, shortening the help text doesn't fix the problem of the eval error list being too big and full of _non-errors_. Its size is still O(n).

@edolstra: Is it possible to filter out broken and unsupported packages from the eval error list?
