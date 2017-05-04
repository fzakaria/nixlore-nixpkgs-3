From: "apeschar" <apeschar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.PyLD: init at 0.7.2
Date: Thu, 04 May 2017 18:55:55 +0000
Message-ID: <25486.c299277235@nixpkgs.nixlore.dev>
In-Reply-To: <25486@nixpkgs.nixlore.dev>
References: <25486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25486#issuecomment-299277235
X-GitHub-Login: apeschar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks again.

Fixed the stray `inherit` you pointed out, and moved the reference with a few other py* packages.

I guess I didn't really think about the point of testing my package before. Anyway, for the purpose if knowing whether the package did not break, what we have now in the way of tests is good enough.
