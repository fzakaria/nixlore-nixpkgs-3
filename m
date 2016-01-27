From: "sergei-mironov" <sergei-mironov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Support SOCKS5 proxy for the Syncthing service
Date: Wed, 27 Jan 2016 19:57:28 +0000
Message-ID: <11738.c175824398@nixpkgs.nixlore.dev>
In-Reply-To: <11738@nixpkgs.nixlore.dev>
References: <11738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11738#issuecomment-175824398
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated my system, so there should be no more conflicts.

@jgillich, Upstream has tricky policy regarding the environment. They use http_proxy for http- parts of system and all_proxy for binary parts. IMHO, for now, it is better to know exactly what variable we are changing.
