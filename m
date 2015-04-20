From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkIf is broken, modules get unexpected arguments
Date: Mon, 20 Apr 2015 22:54:04 +0000
Message-ID: <7488.c94587046@nixpkgs.nixlore.dev>
In-Reply-To: <7488@nixpkgs.nixlore.dev>
References: <7488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7488#issuecomment-94587046
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp makes sense. But what should I do when there's a ton of other options in nixpkgs.config some of which are to be `mkIf`ed too? I guess I need to `mkMerge` `mkIf`ed attribute sets, but this is soooo ugly.
