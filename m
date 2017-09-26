From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bash-supergenpass: init at 2012-11-02
Date: Tue, 26 Sep 2017 09:14:41 +0000
Message-ID: <29797.c332137599@nixpkgs.nixlore.dev>
In-Reply-To: <29797@nixpkgs.nixlore.dev>
References: <29797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29797#issuecomment-332137599
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The choice of the hash algorithm seems a little bit strange to me: https://github.com/lanzz/bash-supergenpass/blob/master/supergenpass.sh#L12

I would have chosen something like bcrypt or PBKDF2 at least.
