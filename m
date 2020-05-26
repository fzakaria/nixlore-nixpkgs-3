From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa fails to (cross-)compile
Date: Tue, 26 May 2020 21:25:32 +0000
Message-ID: <88961.c634287944@nixpkgs.nixlore.dev>
In-Reply-To: <88961@nixpkgs.nixlore.dev>
References: <88961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88961#issuecomment-634287944
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, looks like the solution in #87705 is indeed partial, because `mesa` doesn’t build even on origin/master from 2 hours ago (with the `nativeBuildInputs` change applied).

What really is going on there is way over my head, so I’ll leave this to somebody who understands it better.
