From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thrift: fix build
Date: Thu, 10 Jan 2019 22:24:03 +0000
Message-ID: <53726.c453278374@nixpkgs.nixlore.dev>
In-Reply-To: <53726@nixpkgs.nixlore.dev>
References: <53726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53726#issuecomment-453278374
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Although I can't reproduce the issue in the manual example with `list_keyspaces` with a local `cassandra` instance, I guess it's better to not break the constraint then. Should we simply override `thrift` in the `pycassa` expression accordingly?

I think we should do that, though there's usually not much else we can do with these kind of issues.
