From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hardening: Lynis recommendations
Date: Wed, 03 Jul 2019 20:08:01 +0000
Message-ID: <63768.c508237399@nixpkgs.nixlore.dev>
In-Reply-To: <63768@nixpkgs.nixlore.dev>
References: <63768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63768#issuecomment-508237399
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse is openvas/GVM one of them? It's the only thing it complains about on NixOS targets. (I work for the company that develops it)

![Screenshot from 2019-07-03 22-03-28](https://user-images.githubusercontent.com/91113/60621619-65ef6880-9dde-11e9-8604-3284efd56abf.png)

It's not a very high security risk. The worst thing that can happen is that someone knows the uptime of your system. Other popular linux distros have it also enabled.
