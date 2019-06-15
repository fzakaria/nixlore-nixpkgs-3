From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Patching packages that ship a configure script requires significant overrides
Date: Sat, 15 Jun 2019 20:58:51 +0000
Message-ID: <31236.c502399011@nixpkgs.nixlore.dev>
In-Reply-To: <31236@nixpkgs.nixlore.dev>
References: <31236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31236#issuecomment-502399011
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, when considering automatic version updates mechanisms, using the original Git repository and autoreconf should ease bots which check for updates through in Git repositories vs release tarballs.
