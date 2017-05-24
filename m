From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make a service abstraction layer
Date: Wed, 24 May 2017 18:27:25 +0000
Message-ID: <26067.c303811002@nixpkgs.nixlore.dev>
In-Reply-To: <26067@nixpkgs.nixlore.dev>
References: <26067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26067#issuecomment-303811002
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin Yeah that sounds pretty good to me!

We'll probably want to have variants of `module-list.nix` for various environments, in order to filter out services that don't support particular environments.
