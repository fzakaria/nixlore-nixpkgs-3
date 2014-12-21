From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Create service abstraction layer (proposal, prototype)
Date: Sun, 21 Dec 2014 15:18:54 +0000
Message-ID: <5246.c67773468@nixpkgs.nixlore.dev>
In-Reply-To: <5246@nixpkgs.nixlore.dev>
References: <5246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5246#issuecomment-67773468
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok mkOptional is not needed anymore thanks to @nbp https://github.com/NixOS/nixpkgs/pull/5421 we can now use mkSinkUndeclaredOptions for options we want to ignore in process managers. I've started implementing simple user services using supervisord, that will be based on https://github.com/kiberpipa/nix-rehash/tree/master/nix-services
