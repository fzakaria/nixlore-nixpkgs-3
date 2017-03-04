From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos.python35Packages.jupyter collides with itself (or its dependencies)
Date: Sat, 04 Mar 2017 09:41:25 +0000
Message-ID: <23466.c284140503@nixpkgs.nixlore.dev>
In-Reply-To: <23466@nixpkgs.nixlore.dev>
References: <23466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23466#issuecomment-284140503
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What method of setting up an environment do you mean? `buildEnv`, or `withPackages`? The latter is used throughout the section. The former was originally used, but, because `withPackages` covers most use cases it was replaced with that in the docs.

You can always open a PR with documentation changes. Improvements are very much appreciated!
