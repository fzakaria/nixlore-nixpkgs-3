From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsWithPackages uses dependencies from wrong package set
Date: Tue, 05 Sep 2017 23:19:44 +0000
Message-ID: <27083.c327330002@nixpkgs.nixlore.dev>
In-Reply-To: <27083@nixpkgs.nixlore.dev>
References: <27083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27083#issuecomment-327330002
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The rest of nixpkgs does overriding with overrides. Having a way to do it another way can be useful (e.g. "use flags" are very useful, despite being rejected from the official nixpkgs). Not properly supporting overrides, however, is plain surprising.

The Haskell package sets in Nixpkgs have the same problem and use the same solution.

> I fail to see how that would help with the above points.

It makes the bad override scenario in the original post impossible to construct.

> I think there should be an option to simply write ... (when it doesn't break anything) instead of overriding the whole set.

I would be happy to merge that PR.
