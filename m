From: "3noch" <3noch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fixing ue4 package
Date: Fri, 30 Apr 2021 15:34:49 +0000
Message-ID: <17162.c830179303@nixpkgs.nixlore.dev>
In-Reply-To: <17162@nixpkgs.nixlore.dev>
References: <17162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17162#issuecomment-830179303
X-GitHub-Login: 3noch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see now that it's referring to things in the source directory. Perhaps you can just copy those to `$out` and then specify the RPATH to there since that will be a full nix path.
