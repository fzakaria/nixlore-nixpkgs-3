From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-unifi: init at 1.2.5
Date: Tue, 27 Sep 2016 08:46:24 +0000
Message-ID: <19001.c249804103@nixpkgs.nixlore.dev>
In-Reply-To: <19001@nixpkgs.nixlore.dev>
References: <19001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19001#issuecomment-249804103
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fridh, tests ran (the urllib3 dependency was added specifically to make the tests on python3 work). I built (which ran the tests) both on python2.7 and 3.5 and ensured the actual application worked.

I did not use `nox review`, correct, but what additional tests does that run? Or rather, why didn't my install fail if tests run there as part of building?
