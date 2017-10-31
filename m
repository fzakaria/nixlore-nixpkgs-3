From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Bring Darwin frameworks and libs into scope in all packages by default
Date: Tue, 31 Oct 2017 01:56:52 +0000
Message-ID: <10653.c340636739@nixpkgs.nixlore.dev>
In-Reply-To: <10653@nixpkgs.nixlore.dev>
References: <10653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10653#issuecomment-340636739
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wizeman @orivej another example of an accidentally closed issue

@pikajude I'm still on the fence about this one but could be swayed if you feel strongly about it. I definitely don't like having to pass all the frameworks around explicitly, but am also fearful of some very easy confusion with some of the Apple libraries, including things like `ICU` vs. `icu`
