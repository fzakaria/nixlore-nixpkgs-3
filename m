From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rmilter: Fix a couple of bugs
Date: Sat, 21 Jan 2017 21:26:29 +0000
Message-ID: <21866.c274289351@nixpkgs.nixlore.dev>
In-Reply-To: <21866@nixpkgs.nixlore.dev>
References: <21866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21866#issuecomment-274289351
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@avnik If rmilter can't listen on more than one socket the Nix module shouldn't allow someone to configure more than one socket.
