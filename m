From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mininet: init at 2.3.0d4
Date: Thu, 08 Nov 2018 09:50:29 +0000
Message-ID: <41261.c436935974@nixpkgs.nixlore.dev>
In-Reply-To: <41261@nixpkgs.nixlore.dev>
References: <41261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41261#issuecomment-436935974
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bumped the package that is now compatible with python3 ! While the patch was recgonized as useful it hasn't been merged yet so I say let's merge this and I will keep pushing for it to be merged (basically mininet assumes debian's `which` behavior which is different from gnu `which`'s behavior).
