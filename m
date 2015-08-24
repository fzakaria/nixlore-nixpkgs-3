From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hexen fails to build; recipe for target 'm_misc.o' failed
Date: Mon, 24 Aug 2015 19:59:51 +0000
Message-ID: <9421.c134359153@nixpkgs.nixlore.dev>
In-Reply-To: <9421@nixpkgs.nixlore.dev>
References: <9421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9421#issuecomment-134359153
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, that's a good point. If it isn't meant to run on x86_64, would there be some way to indicate as such in the `.nix` file, eg. using an `assert`?
