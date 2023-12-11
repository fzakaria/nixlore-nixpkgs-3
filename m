From: "zoechi" <zoechi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSH substituter with nologin as shell should not result in serialized integer error
Date: Mon, 11 Dec 2023 15:13:03 +0000
Message-ID: <37287.c1850277476@nixpkgs.nixlore.dev>
In-Reply-To: <37287@nixpkgs.nixlore.dev>
References: <37287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37287#issuecomment-1850277476
X-GitHub-Login: zoechi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just run into this error running `nixos-rebuild --target-host --flake .#my-host ...`
