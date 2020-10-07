From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ms-python.python vscode extension fails with "... Couldn't find a valid ICU package ..."
Date: Wed, 07 Oct 2020 16:48:54 +0000
Message-ID: <73810.c705062394@nixpkgs.nixlore.dev>
In-Reply-To: <73810@nixpkgs.nixlore.dev>
References: <73810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73810#issuecomment-705062394
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was thinking of just making vscode into a `buildFHSUserEnv` and just add dotnet dependencies and a few other runtimes to the closure

This would solve a lot of other issues with extensions having pre-built binaries
