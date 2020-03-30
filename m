From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: do not invoke wrapProgram directly, make a wrapProgramsHook
Date: Mon, 30 Mar 2020 16:44:32 +0000
Message-ID: <78792.c606112095@nixpkgs.nixlore.dev>
In-Reply-To: <78792@nixpkgs.nixlore.dev>
References: <78792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78792#issuecomment-606112095
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl wouldn't such a patching based approach likely be more complex than just generating things properly in the first place? - unless...you make the wrapper execute based on some sort of easy to modify description file.

Which is I guess the same as the JSON suggestion, just asking whether we should have that generated at Nix time or used at runtime.

We've run into some sort of classic compositionality problem here.
