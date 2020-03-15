From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kicad-unstable-small: init to build kicad-unstable's base on hydra
Date: Sun, 15 Mar 2020 23:30:04 +0000
Message-ID: <82634.c599280333@nixpkgs.nixlore.dev>
In-Reply-To: <82634@nixpkgs.nixlore.dev>
References: <82634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82634#issuecomment-599280333
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl i've changed it to use `recursiveUpdate`, it didn't affect the build output, i assume the metadata is stored separately, the libraries aren't directly addressable so i couldn't use `nix repl` to check if this worked...
