From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cacert blacklisting & UTF-8 encoding
Date: Wed, 09 Aug 2017 17:43:59 +0000
Message-ID: <27576.c321328996@nixpkgs.nixlore.dev>
In-Reply-To: <27576@nixpkgs.nixlore.dev>
References: <27576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27576#issuecomment-321328996
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, weird, I tested it with a CA that had special characters its name. Well, probably wasn't UTF-8 encoded after all. :)

I will test and apply your patch. Thanks!
