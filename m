From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbstripout: fix tests
Date: Mon, 09 Apr 2018 17:53:37 +0000
Message-ID: <38370.c379838012@nixpkgs.nixlore.dev>
In-Reply-To: <38370@nixpkgs.nixlore.dev>
References: <38370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38370#issuecomment-379838012
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that on 18.03, nbstripout is still an older version which builds fine. So there is no need to backport this if the upgrade from 0.3.0 to 0.3.1 isn't backported either.
