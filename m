From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systematize the error-prone stdenv bootstrapping dance
Date: Fri, 28 Oct 2016 15:50:21 +0000
Message-ID: <11486.c256956892@nixpkgs.nixlore.dev>
In-Reply-To: <11486@nixpkgs.nixlore.dev>
References: <11486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11486#issuecomment-256956892
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I _think_ the process that leads to those steps should be automatable, if you give Nix the right information to reason about the steps programmatically.
