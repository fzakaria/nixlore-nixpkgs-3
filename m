From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zmq: fix checking
Date: Thu, 20 Nov 2014 09:01:42 +0000
Message-ID: <5059.c63778559@nixpkgs.nixlore.dev>
In-Reply-To: <5059@nixpkgs.nixlore.dev>
References: <5059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5059#issuecomment-63778559
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is an rc version and it's called `zeromq` in all-packages. So before patching it I'm thinking of removing it.
Also what's the difference between `pkgs/development/libraries/zeromq` and `pkgs/servers/zeromq`? The new 4.1 has to be considered a server?
