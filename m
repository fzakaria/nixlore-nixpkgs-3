From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sqlalchemy: 1.2.7 -> 1.2.8
Date: Fri, 22 Jun 2018 14:35:36 +0000
Message-ID: <42180.c399463986@nixpkgs.nixlore.dev>
In-Reply-To: <42180@nixpkgs.nixlore.dev>
References: <42180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42180#issuecomment-399463986
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill What does the error look like that this fixes? Could you post them?

I found some other python tests in some other builds (dependencies of ghc) failing with musl that are related to TCP buffers (namely https://github.com/pyca/pyopenssl/issues/768), and woud like to know if this is somewhat similar.
