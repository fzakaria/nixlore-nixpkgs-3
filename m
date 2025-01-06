From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.GitPython: set path to git executable
Date: Mon, 06 Jan 2025 14:31:47 +0000
Message-ID: <41844.c2573232974@nixpkgs.nixlore.dev>
In-Reply-To: <41844@nixpkgs.nixlore.dev>
References: <41844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41844#issuecomment-2573232974
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the motivation for this change?

to make gitpython work even if git is not in the PATH.

> This makes my development environment and my built application behave differently, since I need to populate `PATH` for one, but not for the other.

Which means that you're using Nix only for one of the two, so differences are expected.
