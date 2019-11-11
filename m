From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeOverridable forces its original attrset rendering assert+override unusable
Date: Mon, 11 Nov 2019 10:07:35 +0000
Message-ID: <53487.c552377130@nixpkgs.nixlore.dev>
In-Reply-To: <53487@nixpkgs.nixlore.dev>
References: <53487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53487#issuecomment-552377130
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl Hmmm, yes, I think, you are right. `//` needs to force the set of keys, to be able to merge the attrsets 🤔.
