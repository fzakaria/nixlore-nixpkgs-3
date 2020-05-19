From: "petersjt014" <petersjt014@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Switch p7zip to actively maintained fork
Date: Tue, 19 May 2020 22:53:55 +0000
Message-ID: <88147.c631129428@nixpkgs.nixlore.dev>
In-Reply-To: <88147@nixpkgs.nixlore.dev>
References: <88147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88147#issuecomment-631129428
X-GitHub-Login: petersjt014
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry for the negativity

No problem, this was going to be messy no matter what.

I'd agree that upstreaming the nixpkgs fixes should be first priority, and that a big 7zip --> p7zip refactor should be farther down the road. In the meantime, do you think we could simply switch to the new fork while keeping the patches in the build process? It look like that we'd have at least a few less vulns, which would be useful even if it's still marked as insecure since some people/processes are still using it anyway.

Do you think that can that be done now, or does it need to wait for #87837?

also: cc @7c6f434c (Michael Raskin), the maintainer.
