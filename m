From: "druimalban" <druimalban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix mg building on darwin by changing to new upstream
Date: Thu, 07 May 2020 16:09:50 +0000
Message-ID: <85627.c625349674@nixpkgs.nixlore.dev>
In-Reply-To: <85627@nixpkgs.nixlore.dev>
References: <85627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85627#issuecomment-625349674
X-GitHub-Login: druimalban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it make sense to just use ibara/mg to not having to patch it ourself?

I think so? It removes the dependency on libbsd.

I have just tested it and it works just as fine. Should I push to this PR?
