From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] java program: Init.
Date: Sat, 05 Mar 2016 15:23:47 +0000
Message-ID: <13661.c192671199@nixpkgs.nixlore.dev>
In-Reply-To: <13661@nixpkgs.nixlore.dev>
References: <13661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13661#issuecomment-192671199
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would call that an implementation detail. Since it just calls the setup-hook, the actual environment variable may be different... and in fact, JAVA_HOME gets set to a somewhat random subdirectory of jdk.home for openjdk.

I'll add some more documentation, but I don't think going into that level of detail is useful.
