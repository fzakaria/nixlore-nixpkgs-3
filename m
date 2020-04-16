From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] cut-the-crap: init at 1.0.0
Date: Thu, 16 Apr 2020 11:13:43 +0000
Message-ID: <75794.c614586192@nixpkgs.nixlore.dev>
In-Reply-To: <75794@nixpkgs.nixlore.dev>
References: <75794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75794#issuecomment-614586192
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@turion What are you referring to?

`cut-the-crap` was originally not uploaded to Hackage, so it didn't automatically appear in the Haskell package set here in nixpkgs.

However, it appears that @jappeace has since uploaded to Hackage, so now it should be easy to just use `haskellPackages.cut-the-crap`.

Although you're right that uploading to Stackage (in addition to Hackage) would make it easier to make sure `cut-the-crap` builds here in nixpkgs.
