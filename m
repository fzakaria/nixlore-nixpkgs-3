From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] modularity: Document the ability to use non-files in imports
Date: Wed, 28 Nov 2018 14:25:31 +0000
Message-ID: <50503.c442464509@nixpkgs.nixlore.dev>
In-Reply-To: <50503@nixpkgs.nixlore.dev>
References: <50503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50503#issuecomment-442464509
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When you misspell an option in a nixos configuration file the error message does not contain the line number (it does tell the filename though). So, this statement would then only apply to syntactical errors (where nix usually shows the line numbers)?
Btw.: I did just try importing a module by function and it actually does tell me the line number of  a syntax error. I could not see any difference in behavior.
Under what circumstance would that debugging problem, you refer to, occur?
