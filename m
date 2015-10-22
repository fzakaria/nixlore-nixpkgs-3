From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchzip: respect the `name` argument
Date: Thu, 22 Oct 2015 16:50:56 +0000
Message-ID: <10539.c150287843@nixpkgs.nixlore.dev>
In-Reply-To: <10539@nixpkgs.nixlore.dev>
References: <10539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10539#issuecomment-150287843
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I could of course have given the package in question a name which ends in "zip", but in the case of fetchzip, the result is a directory, not a file, so having name = "foo.zip" when it really is a directory feels weird.
