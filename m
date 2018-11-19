From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add check phase to ninja setup hook
Date: Mon, 19 Nov 2018 05:43:19 +0000
Message-ID: <50527.c439777887@nixpkgs.nixlore.dev>
In-Reply-To: <50527@nixpkgs.nixlore.dev>
References: <50527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50527#issuecomment-439777887
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a side note, it would be nice to have support for wrapping tests in the setup hooks so that we do not need to do

https://github.com/NixOS/nixpkgs/blob/0925c482c8378e8a6a8724edc6596ea60f90a113/pkgs/development/libraries/libdazzle/default.nix#L28-L33
