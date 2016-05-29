From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs.runCommand: passAsFile (buildCommand can be very long)
Date: Sun, 29 May 2016 22:20:25 +0000
Message-ID: <15803.c222386176@nixpkgs.nixlore.dev>
In-Reply-To: <15803@nixpkgs.nixlore.dev>
References: <15803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15803#issuecomment-222386176
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if `stringLength` is really much faster than just passing a file.
