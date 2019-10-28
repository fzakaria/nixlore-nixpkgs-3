From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [19.09] firefox: mark as insecure and remove myself as maintainer
Date: Mon, 28 Oct 2019 21:29:22 +0000
Message-ID: <72126.c547154313@nixpkgs.nixlore.dev>
In-Reply-To: <72126@nixpkgs.nixlore.dev>
References: <72126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72126#issuecomment-547154313
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should be mentioned in the release notes along with instructions on how to install firefox from the unstable channel.

I think it's also important to mention someone could use the binary version of firefox. It's just the source based version of firefox in NixOS will only be esr on stable release. Don't really want someone to make the assumption, for whatever reason, NixOS will never have the latest firefox unless you use unstable.
