From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] macdylibbundler: init
Date: Mon, 08 Apr 2019 10:41:28 +0000
Message-ID: <59173.c480779769@nixpkgs.nixlore.dev>
In-Reply-To: <59173@nixpkgs.nixlore.dev>
References: <59173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59173#issuecomment-480779769
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds on non-osx systems, but is less useful there because it wants `otool` in the PATH. Not sure if `otool` can be packaged, or if this package should be restricted to OSX then.
