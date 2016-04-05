From: "angus-g" <angus-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add Caddy and its NixOS module
Date: Tue, 05 Apr 2016 01:34:03 +0000
Message-ID: <11987.c205582824@nixpkgs.nixlore.dev>
In-Reply-To: <11987@nixpkgs.nixlore.dev>
References: <11987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11987#issuecomment-205582824
X-GitHub-Login: angus-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I've updated caddy to v0.8.2 (it's actually a commit slightly past that, otherwise there's a lot of dependency awkwardness), and the service is now using ambient capabilities through systemd instead of the capwrap.c program.
