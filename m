From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.twisted: move twisted cache generation to postFixup
Date: Wed, 23 Oct 2019 13:14:00 +0000
Message-ID: <71792.r305878498@nixpkgs.nixlore.dev>
In-Reply-To: <71792@nixpkgs.nixlore.dev>
References: <71792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71792#pullrequestreview-305878498
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Very weird, how would the change in intermediate representation change the load order? Changing `$out` after fixup isn't ideal, but since this fixes a regression we shouldn't delay merging.

Thanks a lot for debugging this!

Reviewed-by: timokau <timokau@users.noreply.github.com>
