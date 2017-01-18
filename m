From: "nixy" <nixy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enhance gnupg experience on OS X
Date: Wed, 18 Jan 2017 13:22:09 +0000
Message-ID: <16286.c273473616@nixpkgs.nixlore.dev>
In-Reply-To: <16286@nixpkgs.nixlore.dev>
References: <16286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16286#issuecomment-273473616
X-GitHub-Login: nixy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirelagin Thanks that worked.

I still have a lot of questions about whether this shouldn't be changed. As it is now I have to do a package override in order to get this to work without an external dependency. I rather think it should be the other way around. That anything involving external dependency should have to be explicitly specified in an override.
