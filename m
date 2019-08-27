From: "drets" <drets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.jenkinsapi: fixing tests
Date: Tue, 27 Aug 2019 11:02:22 +0000
Message-ID: <66937.c525252149@nixpkgs.nixlore.dev>
In-Reply-To: <66937@nixpkgs.nixlore.dev>
References: <66937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66937#issuecomment-525252149
X-GitHub-Login: drets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mmahut I spent some time on it. Sorry, can't spend more, a lot of work at work.

But now I am curious what the fix is. :) 

BTW you can add `pykerberos` to `checkInputs` and then no need to remove any tests.
