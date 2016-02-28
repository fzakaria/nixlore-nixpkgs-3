From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] love: fix broken 0.8.2 + added version 0.72
Date: Sun, 28 Feb 2016 09:39:39 +0000
Message-ID: <13518.c189831905@nixpkgs.nixlore.dev>
In-Reply-To: <13518@nixpkgs.nixlore.dev>
References: <13518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13518#issuecomment-189831905
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that I would prefer to allow installing a single LÖVE version and just running `love`, I guess a wrapper package depending on all the available versions and having just symlinks to their interpreters would be the best scenario. That way you can install `love-multiplexer` and one of the versions as the default (without conflicts).
