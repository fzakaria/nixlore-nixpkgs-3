From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rss2email: move from /var to /var/lib
Date: Sat, 12 Dec 2020 20:27:58 +0000
Message-ID: <85317.c743830178@nixpkgs.nixlore.dev>
In-Reply-To: <85317@nixpkgs.nixlore.dev>
References: <85317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85317#issuecomment-743830178
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais can you gate this on `stateVersion` and move it to the preStart script?
