From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add automatic generation of library function documentation
Date: Mon, 31 Dec 2018 13:06:31 +0000
Message-ID: <53055.c450643767@nixpkgs.nixlore.dev>
In-Reply-To: <53055@nixpkgs.nixlore.dev>
References: <53055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53055#issuecomment-450643767
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One note about this: The path for overrides will not work with this version (at the moment). That requires a change in `nixdoc`.

Overrides are not actually in use yet though, so it does not matter much for now.
