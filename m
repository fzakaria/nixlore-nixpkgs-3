From: "SRGOM" <SRGOM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Feature/qt clang integration
Date: Sun, 29 Sep 2019 13:14:07 +0000
Message-ID: <61348.c536299410@nixpkgs.nixlore.dev>
In-Reply-To: <61348@nixpkgs.nixlore.dev>
References: <61348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61348#issuecomment-536299410
X-GitHub-Login: SRGOM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@deadloko I'm trying to update qtc to 4.10.0 but I'm not sure what all needs to change here. Could you list some expected changes and tests (I see one detailed testing procedure you've mentioned in the original comment) that would help me change with enough confidence to create a PR?

Some info if it helps- currently just downloading 4.10.0 gives me a `patch already applied` error for the accompanying patch, and without it a linking error after an hour of compilation.
