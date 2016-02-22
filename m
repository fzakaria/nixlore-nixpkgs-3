From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP, RFC] networking: add veth pairs via nix config
Date: Mon, 22 Feb 2016 19:44:23 +0000
Message-ID: <13181.c187345195@nixpkgs.nixlore.dev>
In-Reply-To: <13181@nixpkgs.nixlore.dev>
References: <13181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13181#issuecomment-187345195
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you have a use case in mind here? I mean, as you point out, this can't be used with typical container tools, because one half of the veth pair will be destroyed when the target namespace is destroyed. Also, such tools probably expect to create/configure the veth pairs themselves anyway.
