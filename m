From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Matplotlib 2.2.3 fails to launch a plot window, under SageMath 8.4
Date: Fri, 23 Nov 2018 17:09:12 +0000
Message-ID: <50959.c441288504@nixpkgs.nixlore.dev>
In-Reply-To: <50959@nixpkgs.nixlore.dev>
References: <50959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50959#issuecomment-441288504
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if the default backend is gtk based: see this article in the wiki: https://nixos.wiki/wiki/Python#Gnome
You probably need to run sage inside `nix-shell -p gobjectIntrospection gtk3`
For other backends, I don't know.
