From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fribidi: update source
Date: Fri, 15 Dec 2017 23:33:13 +0000
Message-ID: <32725.c352137749@nixpkgs.nixlore.dev>
In-Reply-To: <32725@nixpkgs.nixlore.dev>
References: <32725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32725#issuecomment-352137749
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's an optional dependency.

By the way, previously `fribidi` was built without `glib` at all. It might make sense to disable it by default from closure size perspective.
