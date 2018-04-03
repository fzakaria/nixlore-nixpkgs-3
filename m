From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-shell-extensions-3.28 are broken on unstable
Date: Tue, 03 Apr 2018 13:03:07 +0000
Message-ID: <38377.c378242078@nixpkgs.nixlore.dev>
In-Reply-To: <38377@nixpkgs.nixlore.dev>
References: <38377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38377#issuecomment-378242078
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it only works in bash and globally installed packages or something. I would not rely on it since I consider it an ugly impurity.

I would prefer the first solution since it will be the cleanest and could be possibly automated in the future, but number two is fine too.
