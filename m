From: "michelk" <michelk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rJava: adding missing dependencies and setting JAVA-env-variables
Date: Mon, 06 Oct 2014 05:34:24 +0000
Message-ID: <4225.c57976259@nixpkgs.nixlore.dev>
In-Reply-To: <4225@nixpkgs.nixlore.dev>
References: <4225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4225#issuecomment-57976259
X-GitHub-Login: michelk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it would be a good idea to move the `sha256` and `version` of the  packages into a `json`-file, in order to facilitate package-updates within `R`.
