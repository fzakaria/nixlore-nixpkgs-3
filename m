From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell/mysql: test tries to connect to local mysql
Date: Wed, 16 Nov 2016 19:30:56 +0000
Message-ID: <20478.c261046959@nixpkgs.nixlore.dev>
In-Reply-To: <20478@nixpkgs.nixlore.dev>
References: <20478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20478#issuecomment-261046959
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't it be lovely if we could hook the NixOS services infrastructure into tests to create temporary services for tests? 😄  and of course it would work on non-NixOS platforms...

Until that time though, we'll probably just have to disable the test.
