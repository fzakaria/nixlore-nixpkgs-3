From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xss-lock: specify a default locker
Date: Fri, 04 Jan 2019 15:34:03 +0000
Message-ID: <53404.r189411618@nixpkgs.nixlore.dev>
In-Reply-To: <53404@nixpkgs.nixlore.dev>
References: <53404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53404#pullrequestreview-189411618
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Admittedly I was unsure what a sensitive default is in this case when I wrote this module as I don't know enough about X internals and how locking works (and if there are differences between desktop environments).

The implementation seems fine though, so if this is a sensitive default I'm totally :+1: for merging.
