From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildGoModule seems to hang while trying to "build" mtail
Date: Thu, 06 Feb 2020 16:34:12 +0000
Message-ID: <79355.c582991052@nixpkgs.nixlore.dev>
In-Reply-To: <79355@nixpkgs.nixlore.dev>
References: <79355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79355#issuecomment-582991052
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried again and this time I got to the `installing` phase.

My guess is that some dep was just not available or very slow to fetch.
