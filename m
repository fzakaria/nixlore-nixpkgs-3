From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for reloadable services
Date: Sat, 11 Feb 2017 03:14:17 +0000
Message-ID: <1988.c279116999@nixpkgs.nixlore.dev>
In-Reply-To: <1988@nixpkgs.nixlore.dev>
References: <1988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1988#issuecomment-279116999
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suggest few things:

1. As outcome from this ticket, maybe it could be good to add documentation paragraph about how to implement that solution using example that @danbst implemented and describe the pattern?
2. Close the ticket - as "reloadable" configuration is very service specific I don't think we can provide anything much better than dependant services as described above (and confirmed that pattern is working).
