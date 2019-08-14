From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QSql drivers missing
Date: Wed, 14 Aug 2019 11:11:59 +0000
Message-ID: <66547.c521203479@nixpkgs.nixlore.dev>
In-Reply-To: <66547@nixpkgs.nixlore.dev>
References: <66547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66547#issuecomment-521203479
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel I've been able to test this out with `kate` and it works! I'm hoping you will have some advice on how to best integrate this with nixpkgs. My only need for this is `kate`, but potentially there are others. Should we make per application options (as the need arises) so that users can add `kate.override { oracleSupport = true; }` to their `systemPackages`, make this a global thing, something else...? I'm out of my league here so if you have any ideas how to integrate this nicely into nixpkgs I would really appreciate.

Thanks!
