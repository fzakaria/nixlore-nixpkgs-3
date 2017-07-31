From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Convert libs to a fixed-point
Date: Mon, 31 Jul 2017 12:54:18 +0000
Message-ID: <27797.c319058638@nixpkgs.nixlore.dev>
In-Reply-To: <27797@nixpkgs.nixlore.dev>
References: <27797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27797#issuecomment-319058638
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On IRC, @edolstra said that the massive list of inherits is ugly, but probably unavoidable due to the lack of laziness in `with lib`. I clarified with him and he's okay with this change and the ugliness isn't a blocking problem for the merge.

Unless there is further feedback, I'm planning on merging this later today or tomorrow.
