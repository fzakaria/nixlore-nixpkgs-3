From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Support SOCKS5 proxy for the Syncthing service
Date: Tue, 22 Dec 2015 22:01:02 +0000
Message-ID: <11738.c166741943@nixpkgs.nixlore.dev>
In-Reply-To: <11738@nixpkgs.nixlore.dev>
References: <11738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11738#issuecomment-166741943
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry picking creates a new commit, that is why there are conflicts. Just rebase your commit on top of master and they should go away (and drop the upgrade commit, obviously).

Also, why not call the option simply `proxy`?
