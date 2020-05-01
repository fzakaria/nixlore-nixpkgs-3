From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Terminator is not rendering URLs with links
Date: Fri, 01 May 2020 16:34:57 +0000
Message-ID: <86049.c622461257@nixpkgs.nixlore.dev>
In-Reply-To: <86049@nixpkgs.nixlore.dev>
References: <86049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86049#issuecomment-622461257
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could try
```
nix-env -f https://github.com/NixOS/nixpkgs/archive/8855c3a1c728a16b4a9e5e4071d7fc63ef63973a.tar.gz -iA terminator
```
The commit hash is the hash for the merge commit for the PR.
