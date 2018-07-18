From: "tenten8401" <tenten8401@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lutris: init at 0.4.18
Date: Wed, 18 Jul 2018 19:07:03 +0000
Message-ID: <42075.c406041191@nixpkgs.nixlore.dev>
In-Reply-To: <42075@nixpkgs.nixlore.dev>
References: <42075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42075#issuecomment-406041191
X-GitHub-Login: tenten8401
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not trying to install any steam games, but that might be good to do. Perhaps we also need to add the Wine libraries to the LD_LIBRARY_PATH since Lutris installs it's own version of Wine, which isn't patched? Could that be why Wine can't find any of the libraries that are installed?
