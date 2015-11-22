From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs Upstream Dependencies are Offline or Their Declared hash Differs from Actual hash
Date: Sun, 22 Nov 2015 08:01:04 +0000
Message-ID: <11177.c158736049@nixpkgs.nixlore.dev>
In-Reply-To: <11177@nixpkgs.nixlore.dev>
References: <11177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11177#issuecomment-158736049
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@martinvahi: nix-1.10 compiles fine if you set up the environment correctly, i.e. `nix-build -A nix` works in nixpkgs. (And many people seem to be using it.) In your case you were missing some docbook stuff needed for documentation. _We're getting off-topic here._
