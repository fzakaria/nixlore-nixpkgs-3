From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Packages for the python coreapi client
Date: Wed, 14 Aug 2019 13:02:47 +0000
Message-ID: <66391.c521236466@nixpkgs.nixlore.dev>
In-Reply-To: <66391@nixpkgs.nixlore.dev>
References: <66391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66391#issuecomment-521236466
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please change into the tests directory then instead. That way the source won't get on `sys.path`.

I can't find an example how to do that. Is it just changing the directory the tests run from?

EDIT: `itypes` has tests in the root folder, what should I do in that case? I think the current solution works pretty well.
