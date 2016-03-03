From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove which -> type -P bash alias.
Date: Thu, 03 Mar 2016 17:24:22 +0000
Message-ID: <13649.c191871454@nixpkgs.nixlore.dev>
In-Reply-To: <13649@nixpkgs.nixlore.dev>
References: <13649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13649#issuecomment-191871454
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's 400000% more bloated than the alias...

Generally, we want packages to explicitly declare their dependencies, so snapp should depend on `which` explicitly, or be fixed to call `type -p` (AFAIK, `which` is not a standard command).
