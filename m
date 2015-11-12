From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skip broken pandas test when on python 3.5
Date: Thu, 12 Nov 2015 10:52:14 +0000
Message-ID: <10826.c156071385@nixpkgs.nixlore.dev>
In-Reply-To: <10826@nixpkgs.nixlore.dev>
References: <10826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10826#issuecomment-156071385
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar that seems to be an unrelated issue with the new matplotlib 1.5.0.
`test_sql` is indeed failing on Python 3.5. 
I was able to build with these changes. Can you merge?
