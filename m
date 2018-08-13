From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydra: 2017-11-21 -> 2018-08-07
Date: Mon, 13 Aug 2018 21:01:05 +0000
Message-ID: <44841.c412662706@nixpkgs.nixlore.dev>
In-Reply-To: <44841@nixpkgs.nixlore.dev>
References: <44841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44841#issuecomment-412662706
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I approve, with one comment and the desire for one other reviewer, since it's Hydra and Hydra is scary. :P

agreed, I use it on my own, but the more reviews, the safer I feel with this patch :D 

> Why does the test need these extra systemPackages jq and bash? Shouldn't the module be taking care of that anyway?

`bash` was a hack of mine (which can be removed again as stated by @nlewo), `jq` is just used to parse/interpret the output of Hydra's JSON API in the test case and has no use for Hydra itself.`

@nlewo thanks for your feedback!
