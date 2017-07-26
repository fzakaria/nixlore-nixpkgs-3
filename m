From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sshuttle won't build on Darwin
Date: Wed, 26 Jul 2017 10:01:08 +0000
Message-ID: <27643.c318008743@nixpkgs.nixlore.dev>
In-Reply-To: <27643@nixpkgs.nixlore.dev>
References: <27643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27643#issuecomment-318008743
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the darwin kernel does not support tproxy, but that probably is more of an upstream bug.
