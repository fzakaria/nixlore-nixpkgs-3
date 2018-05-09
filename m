From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] generic-stack-builder: attempt to add propagation
Date: Wed, 09 May 2018 21:53:50 +0000
Message-ID: <40248.c387887218@nixpkgs.nixlore.dev>
In-Reply-To: <40248@nixpkgs.nixlore.dev>
References: <40248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40248#issuecomment-387887218
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing I’m not sure about is whether this breaks nix-build for these? Not sure if anyone uses it that way but we probably also need a configure hook to handle that.
