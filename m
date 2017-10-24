From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang 3.5 cannot find C++ header files
Date: Tue, 24 Oct 2017 14:35:19 +0000
Message-ID: <6834.c339011744@nixpkgs.nixlore.dev>
In-Reply-To: <6834@nixpkgs.nixlore.dev>
References: <6834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6834#issuecomment-339011744
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding a note for people like me who arrived here from a search engine:

You probably also want 

`    hardeningDisable = [ "all" ];`

in the shell.nix, because of #18995
