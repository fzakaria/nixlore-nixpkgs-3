From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gopenvpn: init at 0.8
Date: Sun, 04 Dec 2016 10:37:01 +0000
Message-ID: <20859.c264696118@nixpkgs.nixlore.dev>
In-Reply-To: <20859@nixpkgs.nixlore.dev>
References: <20859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20859#issuecomment-264696118
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the wrong pkexec path see my `configureFlags` above. Like I said, I first mixed up ${pkgexecPath} with a package. Does comes gopenvpn with a polkit policy to actually allow `gopenvpn` to run openvpn as a user? If it does, this have to be added the polkit module probably.
