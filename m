From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: traefik: ship webui
Date: Mon, 08 Jun 2020 09:29:29 +0000
Message-ID: <41378.c640487109@nixpkgs.nixlore.dev>
In-Reply-To: <41378@nixpkgs.nixlore.dev>
References: <41378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41378#issuecomment-640487109
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jokogr it probably depends on how much code and how maintainable it is.

If we need to jump through a lot of hoops to update the package, maybe it's better to ship it without the webui, and provide the binary package for those who want the webui.
