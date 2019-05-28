From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] build-fhs-userenv: change to using bubblewrap over chrootenv
Date: Tue, 28 May 2019 09:13:49 +0000
Message-ID: <55973.c496433818@nixpkgs.nixlore.dev>
In-Reply-To: <55973@nixpkgs.nixlore.dev>
References: <55973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55973#issuecomment-496433818
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's just that I worry that we might need to switch back at some point, if we ever need anything bubblewrap doesn't implement or if it proves to be suboptimal in some regard. If we were to expose bubblewrap options, we will never be able to change underlying implementation without breaking reverse compat.
