From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Simplenote: init at 1.0.6
Date: Fri, 11 Nov 2016 22:42:56 +0000
Message-ID: <20289.c260072743@nixpkgs.nixlore.dev>
In-Reply-To: <20289@nixpkgs.nixlore.dev>
References: <20289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20289#issuecomment-260072743
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You might be right but I would like to have the electron maintainers opinion first. Not only because this bundles it's own copy of electron which is probably uncessary but also because source builds are preferred. 

Slack is unfortunately closed source so binary is the only option. 

I get the simplenote recommends the binary to end users but most distributions will repackage. I think it would be best to do that if possible.
