From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keepass: improvements
Date: Mon, 17 Aug 2015 11:37:46 +0000
Message-ID: <9249.c131791210@nixpkgs.nixlore.dev>
In-Reply-To: <9249@nixpkgs.nixlore.dev>
References: <9249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9249#issuecomment-131791210
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@obadz : Thanks for the quick response. 

Not a bad idea to add myself as a maintainer as this script is by no mean lean. Would be a 
first time. Any pre-requisite to be met for that purpose?

Also I thought this script might eventually be adapted so that it can be used by other mono
package (that most likely won't be provide pre-packaged free desktop icons). The script
can also extract free desktop icons from an executable or a dll which is what I was doing
before the package changed to building from source. 

Maybe it could be trigged by an optional field to be used with the new architecture for mono
application (specific mono derivation). The script could use some improvements so that it
require less information.
