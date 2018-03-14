From: "Avaq" <Avaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installed nodePackage has a dependency issue
Date: Wed, 14 Mar 2018 13:06:43 +0000
Message-ID: <36981.c373013911@nixpkgs.nixlore.dev>
In-Reply-To: <36981@nixpkgs.nixlore.dev>
References: <36981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36981#issuecomment-373013911
X-GitHub-Login: Avaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the pinpointDependencies script - it's actually written in JavaScript. I'm scanning it now.

https://github.com/NixOS/nixpkgs/blob/fabbf35d8dcc31fd1f5d9f4ff55fcf48d3746f9e/pkgs/development/node-packages/node-env.nix#L106-L173
