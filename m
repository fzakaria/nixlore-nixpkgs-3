From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclib: 20171219 -> 20180710
Date: Sun, 15 Jul 2018 13:17:53 +0000
Message-ID: <43563.c405091510@nixpkgs.nixlore.dev>
In-Reply-To: <43563@nixpkgs.nixlore.dev>
References: <43563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43563#issuecomment-405091510
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was one more cosmetical issue, now its ready to go :)

I also added a comment mentioning which sage tests are likely to fail. I think this would be another nice use-case for #36842: Since dependencies usually break at the interface, it should be possible to make a quick individualized "did this break sage" check for every dependency that is likely to do so.
