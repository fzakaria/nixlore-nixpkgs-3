From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC Static linking does not work
Date: Wed, 16 Jul 2014 10:03:53 +0000
Message-ID: <3193.c49144953@nixpkgs.nixlore.dev>
In-Reply-To: <3193@nixpkgs.nixlore.dev>
References: <3193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3193#issuecomment-49144953
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, if you want to link `pcre` and friends statically, then you need static versions of those libraries.
