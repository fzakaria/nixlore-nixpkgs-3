From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vcvrack: init at 0.5.1
Date: Sun, 06 May 2018 18:58:21 +0000
Message-ID: <33132.c386904118@nixpkgs.nixlore.dev>
In-Reply-To: <33132@nixpkgs.nixlore.dev>
References: <33132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33132#issuecomment-386904118
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@svanderburg @sorki @yegortimoshenko If you want to use version 0.6 I created a build in my overlay. [This is the commit](https://github.com/mrVanDalo/nix-overlay/commit/eb7d69137f78e01e32481c9eca82dcdfbc695a03) The pain point are the dependencies. Also compiling the Plugins did not work for me, but the Plugin Manager works just fine.
