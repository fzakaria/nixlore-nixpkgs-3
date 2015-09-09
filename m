From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mathics: Fix unit tests
Date: Wed, 09 Sep 2015 08:07:49 +0000
Message-ID: <9712.c138818946@nixpkgs.nixlore.dev>
In-Reply-To: <9712@nixpkgs.nixlore.dev>
References: <9712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9712#issuecomment-138818946
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, didn't think of that. I think I'd still go for minimal diff needed to fix unit tests. That is, put the patch where you have it now and just add the "patches = [...]" line to the existing derivation. If you still want to move it around, do that in a second commit.
