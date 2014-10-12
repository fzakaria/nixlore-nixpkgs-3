From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CMake complains with "sh: ps: command not found" in Nix on darwin
Date: Sun, 12 Oct 2014 15:04:27 +0000
Message-ID: <2561.c58803576@nixpkgs.nixlore.dev>
In-Reply-To: <2561@nixpkgs.nixlore.dev>
References: <2561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2561#issuecomment-58803576
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ps` isn't actually in `coreutils`.
