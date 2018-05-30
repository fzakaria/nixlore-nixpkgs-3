From: "clacke" <clacke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racket: use proper uname, allow for unix sockets
Date: Wed, 30 May 2018 07:10:52 +0000
Message-ID: <41219.c393054165@nixpkgs.nixlore.dev>
In-Reply-To: <41219@nixpkgs.nixlore.dev>
References: <41219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41219#issuecomment-393054165
X-GitHub-Login: clacke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

However, disentangling testing and building is non-trivial. It's not as easy as `doCheck = false`, as what really happens is that the documentation contains tests, or at least triggers errors, and the documentation is built during `buildPhase`.
