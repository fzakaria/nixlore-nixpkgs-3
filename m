From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exhibitor: init at 3.4.9
Date: Thu, 20 Jul 2017 12:48:06 +0000
Message-ID: <27508.c316692257@nixpkgs.nixlore.dev>
In-Reply-To: <27508@nixpkgs.nixlore.dev>
References: <27508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27508#issuecomment-316692257
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

project-info.json is a rather verbose equivalent to a Gem or Cargo lockfile, because the source code of the project doesn't provide specific-enough dependencies for resolution to always produce the same set. You generate it with mvn2nix which is basically just resolving everything for you and writing down the exact versions it found
