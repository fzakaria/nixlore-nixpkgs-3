From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build useful docker images on OS X (darwin)
Date: Tue, 14 Mar 2017 20:48:52 +0000
Message-ID: <16696.c286554982@nixpkgs.nixlore.dev>
In-Reply-To: <16696@nixpkgs.nixlore.dev>
References: <16696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16696#issuecomment-286554982
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wouldn't say `dockerTools` should use the native docker command, because it's fundamentally impure, but try this from @LnL7: https://github.com/LnL7/nix-docker#running-as-a-remote-builder 

I'd like to make something like that easier to use for OSX users, but it should get you reasonably transparent cross-builds like that today.
