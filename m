From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slirp4netns: init at v0.3.0-alpha.2
Date: Mon, 11 Feb 2019 10:21:33 +0000
Message-ID: <55446.c462277768@nixpkgs.nixlore.dev>
In-Reply-To: <55446@nixpkgs.nixlore.dev>
References: <55446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55446#issuecomment-462277768
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I packaged the alpha version because the changelog said *Fix CVE-2019-6778 (rootless-containers/slirp4netns#67)*, and I figured it might not be a problem to init a package to an alpha version, because nobody was already depending on it. It would be different if people were already using slirp4netns, but this can't break anything because nobody will upgrade to it.

Yes, I was using rootless podman for an experiment, but I no longer need it.

Edit: 0.2.1 fixes that vulnerability too, so that would be okay too
