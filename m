From: "chaoflow" <chaoflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: make libxml2 python binding reuse libxml2
Date: Fri, 15 Nov 2013 14:23:50 +0000
Message-ID: <358.c28572024@nixpkgs.nixlore.dev>
In-Reply-To: <358@nixpkgs.nixlore.dev>
References: <358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358#issuecomment-28572024
X-GitHub-Login: chaoflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Exactly, libxml2Python compiles libxml2, but can easily be built against the usual libxml2 derivation.
