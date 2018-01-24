From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error while building Sage
Date: Wed, 24 Jan 2018 22:51:44 +0000
Message-ID: <31714.c360301151@nixpkgs.nixlore.dev>
In-Reply-To: <31714@nixpkgs.nixlore.dev>
References: <31714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31714#issuecomment-360301151
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently sage adds some boilerplate, including a shebang, to the `spkg-install` files at build-time. That should be patched now.

Third time's the charm.
