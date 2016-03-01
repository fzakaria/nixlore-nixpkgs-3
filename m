From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreswan: add package and service to nixos
Date: Tue, 01 Mar 2016 17:33:46 +0000
Message-ID: <13412.c190825597@nixpkgs.nixlore.dev>
In-Reply-To: <13412@nixpkgs.nixlore.dev>
References: <13412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13412#issuecomment-190825597
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It failed to build for me. Do you use `nix.useChroot`? If not, please enable this option (it enables builds sandboxing) and try again. Also maybe some recent changes has broken the build -- try to rebase onto master.
