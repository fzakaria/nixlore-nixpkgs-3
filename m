From: "rickynils" <rickynils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add nix-run and myEnvRun
Date: Fri, 27 Sep 2013 14:16:26 +0000
Message-ID: <1019.c25248102@nixpkgs.nixlore.dev>
In-Reply-To: <1019@nixpkgs.nixlore.dev>
References: <1019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1019#issuecomment-25248102
X-GitHub-Login: rickynils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra I'll add metadata and documentation once we think this is good to have.

I'm open for other suggestions. What I want is what you get today with myEnvFun, but without having to do nix-env -i, because you end up with an outdated environment.
