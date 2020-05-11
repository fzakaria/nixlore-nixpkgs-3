From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/nginx: use sandboxing mode
Date: Mon, 11 May 2020 12:08:49 +0000
Message-ID: <85567.c626662085@nixpkgs.nixlore.dev>
In-Reply-To: <85567@nixpkgs.nixlore.dev>
References: <85567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85567#issuecomment-626662085
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not a `nginx` user so I could certainly be wrong, but I worry these changes might be excessively opinionated for a linux distro to push onto users for a web server. Generally a web server is a bit too varied in what it can do that I would have thought applying changes like these is a bit heavy handed. I would suggest writing a section in the NixOS manual on hardening services and then add a link in the `nginx` section of the manual suggesting these changes.
