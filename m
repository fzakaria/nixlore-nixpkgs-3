From: "f1ori" <f1ori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add eiskaltdcpp, a p2p client for the DC protocol
Date: Wed, 25 Jun 2014 19:11:18 +0000
Message-ID: <3051.c47145069@nixpkgs.nixlore.dev>
In-Reply-To: <3051@nixpkgs.nixlore.dev>
References: <3051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3051#issuecomment-47145069
X-GitHub-Login: f1ori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nslqqq I just tried to add these flags but discovered, that compiling for gtk3 isn't that easy. The cmake-module doesn't use the search paths of nix. As in my experience, the gtk3-port isn't that well maintained and crashes on my other systems regularly, I'm giving up on this and only will supply the qt-version.
