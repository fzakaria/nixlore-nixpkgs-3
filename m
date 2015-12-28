From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crashplan:Bump version, make it all work, and for good measure adopt the package.
Date: Mon, 28 Dec 2015 04:16:21 +0000
Message-ID: <11909.c167480109@nixpkgs.nixlore.dev>
In-Reply-To: <11909@nixpkgs.nixlore.dev>
References: <11909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11909#issuecomment-167480109
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've historically run CrashPlan as root so it could read files to be backed up.  Thinking it over now, I'm not opposed to running it as an unprivileged user that could be added to other groups to give it read access to things.  Maybe it would be desirable to have a "runAsRoot" configurable, or something like that?
