From: "stapelberg" <stapelberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: document design behind `/run/opengl-driver`
Date: Sat, 03 Sep 2016 10:03:11 +0000
Message-ID: <6802.c244538101@nixpkgs.nixlore.dev>
In-Reply-To: <6802@nixpkgs.nixlore.dev>
References: <6802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6802#issuecomment-244538101
X-GitHub-Login: stapelberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that is precisely the error message I was getting. Strangely enough, I didn’t find that issue when googling the error message yesterday.

I feel the fact that drivers are impure should be better pointed out, this is the first time I read about it.

I have to say, I still don’t understand why drivers _have to be_ impure (do they?). Is this to avoid combinatorial explosion (having to build software against all different drivers) or are there any other reasons?
