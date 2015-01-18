From: "ellis" <ellis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] New package: lxqt 0.7
Date: Sun, 18 Jan 2015 19:31:27 +0000
Message-ID: <4347.c70421864@nixpkgs.nixlore.dev>
In-Reply-To: <4347@nixpkgs.nixlore.dev>
References: <4347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4347#issuecomment-70421864
X-GitHub-Login: ellis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c I've put some time into fixing Qt, but a good patch will probably take me many more hours.  I'm having trouble finding such free time.  The only practical solution I see right now is sym-linking /etc/xdg to /run/current-system/sw/etc/xdg and having Qt configured for /etc/xdg (as is standard on many other linux platforms)...  Any thoughts?
