From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deja-dup:add dconf dependency
Date: Wed, 18 Oct 2017 14:29:19 +0000
Message-ID: <30271.c337610254@nixpkgs.nixlore.dev>
In-Reply-To: <30271@nixpkgs.nixlore.dev>
References: <30271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30271#issuecomment-337610254
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also,as the dconf backend is the default,I expect that it is the one with less bugs,and I don't have problems in running it

I would expect apps to use platform-specific backend, i.e. dconf on GNOME, registry on Windows and whatever on KDE.
