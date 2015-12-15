From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dropbox fails to start
Date: Tue, 15 Dec 2015 18:48:47 +0000
Message-ID: <11728.c164853750@nixpkgs.nixlore.dev>
In-Reply-To: <11728@nixpkgs.nixlore.dev>
References: <11728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11728#issuecomment-164853750
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@phunehehe I suppose that, since mesa is already a transitive dependency of dropbox (via qt), the wrapper could be updated. I think that this really should be fixed in (Py)QT, though.
