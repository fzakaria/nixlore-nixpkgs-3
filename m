From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wip: openstackclient: 1.7.1 -> 3.11.0
Date: Tue, 30 May 2017 07:34:38 +0000
Message-ID: <25898.c304798476@nixpkgs.nixlore.dev>
In-Reply-To: <25898@nixpkgs.nixlore.dev>
References: <25898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25898#issuecomment-304798476
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nlewo I'm not really fond of having applications use their own dependency package sets because now you also have to make sure (from a security point of view) to keep those dependencies up to date.
Its to me as if you get a statically compiled binary that may use insecure versions of libraries.
As it becomes more common that (larger) applications fix their dependencies, there sometimes is just no other way. 

I've just sent a mail to `nix-dev` about this general issue. I prefer not to make a decision on this by myself because we may be setting a precedent then.
