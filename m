From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simple backup test suite, bup: enable make test
Date: Mon, 16 Sep 2013 12:22:03 +0000
Message-ID: <967.c24505808@nixpkgs.nixlore.dev>
In-Reply-To: <967@nixpkgs.nixlore.dev>
References: <967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/967#issuecomment-24505808
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@offlinehacker: Take the time and implement it. and submit a patch request.
The way I implemented it test fails early.
If the test fails it will not install. And that's a nice property, isn't it?
Moreover the overhead in maintaining it might
be bigger, because you have to run/test multiple things.

I'm getting tired. If you think differently close this issue.
You can always get the code from my github page.
Its not important enough to me. I just thought other people
might have the same desire:
Be more certain about having a working backup system.
