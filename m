From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustCrate should support nix-shell features
Date: Fri, 06 Apr 2018 07:57:46 +0000
Message-ID: <37945.c379178082@nixpkgs.nixlore.dev>
In-Reply-To: <37945@nixpkgs.nixlore.dev>
References: <37945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37945#issuecomment-379178082
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure how cargo can pick up downloaded crates from environment variables. In `buildRustCrate` a .cargo/config file is used.
