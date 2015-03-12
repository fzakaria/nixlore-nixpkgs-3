From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Calamares: A distribution independent installer framework.
Date: Thu, 12 Mar 2015 17:49:45 +0000
Message-ID: <6285.c78545594@nixpkgs.nixlore.dev>
In-Reply-To: <6285@nixpkgs.nixlore.dev>
References: <6285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6285#issuecomment-78545594
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thoughtpolice, does that mean I have to open a PR against the staging branch?

@7c6f434c, I don't expect the change to break any packages. Either, they use python2 so far, in which case the change is transparent, or they use python3, in which case boost doesn't compile so far.
