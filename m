From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectx: init at v0.5.1
Date: Sun, 12 Aug 2018 09:33:35 +0000
Message-ID: <44929.c412330438@nixpkgs.nixlore.dev>
In-Reply-To: <44929@nixpkgs.nixlore.dev>
References: <44929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44929#issuecomment-412330438
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would make sense to depend on kubectl and patch in its path properly into the scripts. Right now it's possible to install kubectx and get `kubectx: line 44: kubectl: command not found`

We can easily fix this and make it a nicer user experience. :)
