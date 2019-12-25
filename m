From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: geckodriver update to 0.26
Date: Wed, 25 Dec 2019 10:06:01 +0000
Message-ID: <76464.c568878739@nixpkgs.nixlore.dev>
In-Reply-To: <76464@nixpkgs.nixlore.dev>
References: <76464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76464#issuecomment-568878739
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note there is _also_ a mozilla-central mirror on GitHub: https://github.com/mozilla/gecko-dev/tree/master/testing/geckodriver

Unfortunately, `hg convert` which would be the most realistic real solution does not work with remote Mercurial repositorues.
