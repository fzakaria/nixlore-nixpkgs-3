From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: autorandr: upsteam broken and unmaintained
Date: Wed, 27 Jul 2016 11:37:55 +0000
Message-ID: <15466.c235560568@nixpkgs.nixlore.dev>
In-Reply-To: <15466@nixpkgs.nixlore.dev>
References: <15466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15466#issuecomment-235560568
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The autorandr package was switched over to the phillipberdt fork when #16439 was merged. I have now also merged it into the 16.03 branch. Even though it uses the "legacy" branch, which is not based on Python, I think this resolves this issue.

Porting the package to the Python branch remains as an open item but I suppose that could be done under some other ticket?

I'll close this one, if you disagree then please reopen.
