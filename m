From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Usability: warn about nonexistent phases
Date: Sun, 03 Mar 2019 15:48:03 +0000
Message-ID: <56785.c469035252@nixpkgs.nixlore.dev>
In-Reply-To: <56785@nixpkgs.nixlore.dev>
References: <56785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56785#issuecomment-469035252
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 In my specific case it was trying to pass patchPhase to fetchFromGitHub after finding that fetchgit uses mkDerivation; but I didn't notice that fetchgit set a builder.
