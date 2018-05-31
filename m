From: "jhenahan" <jhenahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Test suite of Hasktags fails with GHC 8.4.2 and so I can't install it
Date: Thu, 31 May 2018 20:44:10 +0000
Message-ID: <41079.c393673422@nixpkgs.nixlore.dev>
In-Reply-To: <41079@nixpkgs.nixlore.dev>
References: <41079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41079#issuecomment-393673422
X-GitHub-Login: jhenahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll split off a develop branch (which I should probably do, anyway), and remove the failing testcases from master, then push a new release without the failing cases. In the meantime, i just use `dontCheck` in an overlay.
