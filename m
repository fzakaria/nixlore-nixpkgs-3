From: "joefiorini" <joefiorini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Allow ansible to install on darwin platforms
Date: Tue, 23 Sep 2014 13:25:23 +0000
Message-ID: <4207.c56518593@nixpkgs.nixlore.dev>
In-Reply-To: <4207@nixpkgs.nixlore.dev>
References: <4207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4207#issuecomment-56518593
X-GitHub-Login: joefiorini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated to use `platforms.linux ++ [ "x86_64-darwin" ]` as suggested by @madjar.
