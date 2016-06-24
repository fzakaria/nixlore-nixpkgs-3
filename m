From: "vrthra" <vrthra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mono44: Init at 4.4.1.0
Date: Fri, 24 Jun 2016 21:58:44 +0000
Message-ID: <16462.c228472298@nixpkgs.nixlore.dev>
In-Reply-To: <16462@nixpkgs.nixlore.dev>
References: <16462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16462#issuecomment-228472298
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor I have updated the build configurations after refactoring. On `nix-shell -p nox --run "nox-review wip"`, `fstar, boo, and banshee` fails. However, they seem to fail on building in the current master too.
