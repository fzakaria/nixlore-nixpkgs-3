From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx service recommendedTlsSettings leads to B grade on SSL test
Date: Thu, 24 Aug 2017 06:52:07 +0000
Message-ID: <28493.c324549572@nixpkgs.nixlore.dev>
In-Reply-To: <28493@nixpkgs.nixlore.dev>
References: <28493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28493#issuecomment-324549572
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. How about a warning at activation time then, with the command to
run, and a configuration so that the values are used at run time if
they are there?
